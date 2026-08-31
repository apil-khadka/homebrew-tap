cask "gazebreak" do
  # Experimental self-signed build; it is not Gatekeeper-trusted.
  version "0.1.2"
  sha256 "ba976a6ee6e2ad8447f4d36fe054a4f7af921c7e66273999a4a0907f1e472f0f"

  url "https://github.com/apil-khadka/gazebreak/releases/download/self-v#{version}/GazeBreak-macOS-universal.zip"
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
