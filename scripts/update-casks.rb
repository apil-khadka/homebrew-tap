#!/usr/bin/env ruby

require "digest"
require "json"
require "net/http"
require "open3"
require "tmpdir"
require "uri"

class GitHubClient
  def initialize(token)
    @token = token
  end

  def get(path)
    uri = URI("https://api.github.com/#{path}")
    request = Net::HTTP::Get.new(uri)
    request["Accept"] = "application/vnd.github+json"
    request["X-GitHub-Api-Version"] = "2022-11-28"
    request["Authorization"] = "Bearer #{@token}" unless @token.to_s.empty?

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end
    return JSON.parse(response.body) if response.is_a?(Net::HTTPSuccess)

    raise "GitHub API request failed (#{response.code}): #{response.body}"
  end
end

APPLICATIONS = [
  {
    cask: "Casks/gazebreak.rb",
    repository: "apil-khadka/gazebreak",
    assets: ["GazeBreak-macOS-universal.zip", "GazeBreak-macOS-arm64.zip"],
    universal_assets: ["GazeBreak-macOS-universal.zip"],
  },
  {
    cask: "Casks/privylock.rb",
    repository: "apil-khadka/PrivyLock",
    assets: ["PrivyLock-macOS-universal.zip", "PrivyLock-macOS.zip"],
    universal_assets: ["PrivyLock-macOS-universal.zip", "PrivyLock-macOS.zip"],
  },
].freeze

def download(url, destination)
  _stdout, stderr, status = Open3.capture3(
    "curl", "--fail", "--location", "--silent", "--show-error", "-o", destination, url
  )
  return if status.success?

  raise "download failed for #{url}: #{stderr.strip}"
end

def artifact_checksum(asset, checksum_asset)
  Dir.mktmpdir("homebrew-tap-update") do |directory|
    archive = File.join(directory, asset.fetch("name"))
    download(asset.fetch("browser_download_url"), archive)
    checksum = Digest::SHA256.file(archive).hexdigest

    if checksum_asset
      checksum_file = File.join(directory, checksum_asset.fetch("name"))
      download(checksum_asset.fetch("browser_download_url"), checksum_file)
      published_checksum = File.read(checksum_file)[/\b[a-f0-9]{64}\b/i]&.downcase
      raise "checksum file for #{asset.fetch("name")} has no SHA-256 value" unless published_checksum
      raise "checksum mismatch for #{asset.fetch("name")}" unless published_checksum == checksum
    end

    checksum
  end
end

client = GitHubClient.new(ENV.fetch("GH_TOKEN", ""))
changed = false

APPLICATIONS.each do |application|
  release = client.get("repos/#{application.fetch(:repository)}/releases/latest")
  tag = release.fetch("tag_name")

  unless tag.match?(/\Av\d+\.\d+\.\d+\z/) && !release.fetch("draft") && !release.fetch("prerelease")
    puts "Skipping #{application.fetch(:repository)}: latest release #{tag.inspect} is not a stable vX.Y.Z release."
    next
  end

  assets = release.fetch("assets")
  asset = application.fetch(:assets).filter_map do |name|
    assets.find { |candidate| candidate["name"] == name }
  end.first

  unless asset
    puts "Skipping #{application.fetch(:repository)}: no supported macOS asset in #{tag}."
    next
  end

  checksum_asset = assets.find { |candidate| candidate["name"] == "#{asset.fetch("name")}.sha256" }
  checksum = artifact_checksum(asset, checksum_asset)
  path = application.fetch(:cask)
  content = File.read(path)
  original = content.dup
  version = tag.delete_prefix("v")
  content.sub!(/^  version "[^"]+"$/, "  version \"#{version}\"")
  content.sub!(/^  sha256 "[a-f0-9]{64}"$/, "  sha256 \"#{checksum}\"")
  url_pattern = %r{https://github\.com/#{Regexp.escape(application.fetch(:repository))}/releases/download/[^/]+/[^"\n]+}
  cask_url = "https://github.com/#{application.fetch(:repository)}/releases/download/v\#{version}/#{asset.fetch("name")}"
  content.sub!(url_pattern, cask_url)

  if application.fetch(:universal_assets).include?(asset.fetch("name"))
    content.gsub!(/^  depends_on arch: :arm64\n/, "")
  elsif !content.include?("depends_on arch: :arm64")
    content.sub!(/^  depends_on macos:/, "  depends_on arch: :arm64\n  depends_on macos:")
  end

  next if content == original

  File.write(path, content)
  changed = true
  puts "Updated #{path} to #{tag} using #{asset.fetch("name")}."
end

puts "No cask updates found." unless changed
