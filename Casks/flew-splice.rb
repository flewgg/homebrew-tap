cask "flew-splice" do
  version "1.5.2"
  sha256 "9001afd6cb1f5895cd52bcfc3169850f813409f5e32810ea99fff401b57db5ef"

  url "https://flew.gg/splice/Splice-#{version}.dmg"
  name "Splice"
  desc "Emoji, kaomoji and GIF picker"
  homepage "https://flew.gg/splice"

  livecheck do
    url "https://flew.gg/splice/appcast.xml"
    strategy :sparkle, &:short_version
  end

  disable! date: "2027-01-31", because: "is now downloaded from https://flew.gg/splice and updates itself"

  auto_updates true
  depends_on macos: :tahoe

  app "Splice.app"

  uninstall quit: "gg.flew.splice"

  zap trash: [
    "~/Library/Application Support/gg.flew.splice",
    "~/Library/Caches/gg.flew.splice",
    "~/Library/HTTPStorages/gg.flew.splice",
    "~/Library/Preferences/gg.flew.splice.plist",
  ]
end
