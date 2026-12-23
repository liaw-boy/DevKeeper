cask "devkeeper" do
  version "1.4.1"
  sha256 "5c194723f44b79aeb1ed00f0429c930e893f3043424b3ae11fb577fe20f057fb"

  url "https://github.com/liaw-boy/DevKeeper/releases/download/v#{version}/DevKeeper.dmg"
  name "DevKeeper"
  desc "Developer package manager and vulnerability auditor"
  homepage "https://github.com/liaw-boy/DevKeeper"

  depends_on macos: ">= :sonoma"

  app "DevKeeper.app"

  zap trash: [
    "~/Library/Preferences/com.devkeeper.macos.plist",
  ]

  caveats <<~EOS
    DevKeeper is ad-hoc signed and not notarized, so macOS blocks it the first time.
    Open it once, then go to System Settings > Privacy & Security and choose "Open Anyway".
  EOS
end
