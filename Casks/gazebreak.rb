cask "gazebreak" do
  # Experimental self-signed build; it is not Gatekeeper-trusted.
  version "0.1.0"
  sha256 "f6b741224660100a2a8cb6fdc056a67d283d954554d8b85bcf70b518829fd8ad"

  url "https://github.com/apil-khadka/gazebreak/releases/download/v#{version}/GazeBreak-macOS-arm64.zip"
  name "GazeBreak"
  desc "Quiet macOS menu-bar timer for healthier screen breaks"
  homepage "https://github.com/apil-khadka/gazebreak"

  livecheck do
    url "https://github.com/apil-khadka/gazebreak/releases"
    strategy :github_releases
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "GazeBreak.app"
  uninstall quit: "com.apilkhadka.GazeBreak"

  zap trash: "~/Library/Preferences/com.apilkhadka.GazeBreak.plist"
end
