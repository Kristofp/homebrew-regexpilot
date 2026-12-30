# Version 2 has a name of its own. Under the name of version 1, `brew upgrade` would
# put it over a paid version 1, whose license it does not take.
cask "regexpilot-2" do
  version "2.0.4"
  sha256 "e1db7a04fe9f6c8e323ef8f38267e22d2b54f1241488c4f0e3db1d2c0424e49d"

  url "https://pub-013d2816deaa41b0b7403efaa3d9a6e9.r2.dev/v2/RegexPilot_#{version}_arm64.dmg"
  name "RegexPilot 2"
  desc "Visual editor, builder and tester for regular expressions"
  homepage "https://regexpilot.com/"

  # The file that the app itself reads to find an update.
  livecheck do
    url "https://pub-013d2816deaa41b0b7403efaa3d9a6e9.r2.dev/v2/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "RegexPilot.app"

  uninstall quit: "com.regexpilot.app"

  zap trash: [
    "~/.regexpilot",
    "~/Library/Application Support/com.regexpilot.app",
    "~/Library/Application Support/com.regexpilot.app2",
    "~/Library/Caches/com.regexpilot.app",
    "~/Library/Preferences/com.regexpilot.app.plist",
    "~/Library/WebKit/com.regexpilot.app",
  ]
end
