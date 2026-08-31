cask "privylock" do
  version "1.0.0"
  sha256 "0556bef779a45f597957cf60faafe6fb3c23da7c88d431e91acdce3ef6ae05e7"

  url "https://github.com/apil-khadka/PrivyLock/releases/download/v#{version}/PrivyLock-macOS.zip",
      verified: "github.com/apil-khadka/PrivyLock/"
  name "PrivyLock"
  desc "macOS menu-bar app locker using Touch ID or password authentication"
  homepage "https://github.com/apil-khadka/PrivyLock"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "PrivyLock.app"
  uninstall quit: "com.apil.PrivyLock"

  zap trash: [
    "~/Library/Application Support/AppLock",
    "~/Library/LaunchAgents/com.applock.helper.plist",
  ]
end

