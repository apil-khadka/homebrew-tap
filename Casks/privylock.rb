cask "privylock" do
  version "1.0.2"
  sha256 "3d62d8f765192ddfd44f6dab29d04b351e89fe7f777a6d73c8a1646209f2bfb1"

  url "https://github.com/apil-khadka/PrivyLock/releases/download/v#{version}/PrivyLock-macOS.zip"
  name "PrivyLock"
  desc "macOS menu-bar app locker using Touch ID or password authentication"
  homepage "https://github.com/apil-khadka/PrivyLock"

  livecheck do
    url "https://github.com/apil-khadka/PrivyLock/releases"
    strategy :github_releases
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :monterey

  app "PrivyLock.app"
  uninstall quit: "com.apil.PrivyLock"

  zap trash: [
    "~/Library/Application Support/AppLock",
    "~/Library/LaunchAgents/com.applock.helper.plist",
  ]
end
