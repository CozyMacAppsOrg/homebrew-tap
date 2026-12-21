cask "cozyzip" do
  version "1.2.0"
  sha256 "4a0bb115c870bd7c5195207df2790ad34d9effda5d37c264a65dae56687b9109"

  url "https://cozymacapps.com/downloads/cozyzip/CozyZip-#{version}.dmg"
  name "CozyZip"
  desc "Preview, extract and create archives safely"
  homepage "https://cozymacapps.com/cozyzip/"

  livecheck do
    url "https://cozymacapps.com/downloads/cozyzip/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "CozyZip.app"
  binary "#{appdir}/CozyZip.app/Contents/Helpers/cozyzip"

  # The shared group container (HP69CKB5N4.com.cozymacapps.shared) holds the
  # licences of every CozyMacApps app, so it is deliberately not removed here.
  zap trash: [
    "~/Library/Application Support/CozyZip",
    "~/Library/Caches/com.cozymacapps.cozyzip",
    "~/Library/Containers/com.cozymacapps.cozyzip",
    "~/Library/Containers/com.cozymacapps.cozyzip.finder",
    "~/Library/HTTPStorages/com.cozymacapps.cozyzip",
    "~/Library/Preferences/com.cozymacapps.cozyzip.plist",
  ]
end
