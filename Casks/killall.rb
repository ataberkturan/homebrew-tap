cask "killall" do
  version "0.1"
  sha256 "4d861962a02826aae0b588c2b142429d53ead14abed1fca32532dda092b2efdb"

  url "https://github.com/ataberkturan/killall-macos/releases/download/v#{version}/KillAll-#{version}.zip"
  name "KillAll"
  desc "Menu bar app that restarts stuck system services"
  homepage "https://github.com/ataberkturan/killall-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "KillAll.app"

  uninstall quit: "com.ataberkturan.killall-macos"

  zap trash: [
    "~/Library/Caches/com.ataberkturan.killall-macos",
    "~/Library/HTTPStorages/com.ataberkturan.killall-macos",
    "~/Library/Preferences/com.ataberkturan.killall-macos.plist",
  ]
end
