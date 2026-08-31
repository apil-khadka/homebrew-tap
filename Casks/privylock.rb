cask "privylock" do
  version "1.0.1"
  sha256 "8fe5daba69251fa8e415df7ea004880be853bb65a541bd80e6faa13e86cc8d65"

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
