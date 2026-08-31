cask "gazebreak" do
  # Experimental self-signed build; it is not Gatekeeper-trusted.
  version "0.1.4"
  sha256 "7c07e35f98b7d08d9c247527bb8d51675aae25a0a50e437c65d521031648f063"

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
