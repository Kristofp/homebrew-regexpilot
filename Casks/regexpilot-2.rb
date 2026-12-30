# Version 2 has a name of its own. Under the name of version 1, `brew upgrade` would
# put it over a paid version 1, whose license it does not take.
cask "regexpilot-2" do
  version "2.0.3"
  sha256 "710bb1f3c6183e22902ef36da892f952420986da8f1e2ac769a730027b220800"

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
