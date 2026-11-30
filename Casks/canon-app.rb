cask "canon-app" do
  version "0.1.3"
  sha256 "48c734c875368307347d6129344cf7ff079fc88bd9ea3a6a26bc35e579ede45d"

  url "https://github.com/oncanon/canon/releases/download/v#{version}/Canon-#{version}.zip"
  name "Canon"
  desc "Menu bar companion for the Canon publishing workstation"
  homepage "https://oncanon.dev/"

  livecheck do
    url "https://oncanon.dev/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on formula: "oncanon/tap/canon"
  depends_on macos: :sonoma

  app "Canon.app"

  uninstall quit: "dev.oncanon.Canon"

  zap trash: [
    "~/Library/Caches/dev.oncanon.Canon",
    "~/Library/HTTPStorages/dev.oncanon.Canon",
    "~/Library/Preferences/dev.oncanon.Canon.plist",
  ]
end
