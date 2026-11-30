cask "canon-app" do
  version "0.2.0"
  sha256 "0e9d758b17f9e286197ada77383ac90bd0b9bc24308e2d155dce5a592370fd6a"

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
