cask "gazebreak" do
  version "0.1.5"
  sha256 "5d226e1bf239b47638c26084f703e16a31d22ee8c96a9451d8ab8f3a6da8b0d8"

  url "https://github.com/apil-khadka/gazebreak/releases/download/self-v#{version}/GazeBreak-macOS-universal.zip"
  name "GazeBreak"
  desc "Quiet macOS menu-bar timer for healthier screen breaks"
  homepage "https://github.com/apil-khadka/gazebreak"

  livecheck do
    url "https://github.com/apil-khadka/gazebreak/releases"
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
    regex(/^(?:self-)?v?(\d+(?:\.\d+)+)$/i)
  end

  caveats <<~EOS
    This self-signed build is experimental, not notarized, and not Gatekeeper-trusted.
  EOS

  depends_on macos: :ventura

  app "GazeBreak.app"
  uninstall quit: "com.apilkhadka.GazeBreak"

  zap trash: "~/Library/Preferences/com.apilkhadka.GazeBreak.plist"
end
