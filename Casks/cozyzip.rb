cask "cozyzip" do
  version "1.0.10"
  sha256 "c8ac5663ec39ae72b0a3fac08ed607051ea13fc84dce09092ac9a647b19577ca"

  url "https://cozymacapps.com/downloads/cozyzip/CozyZip-#{version}.dmg"
  name "CozyZip"
  desc "Preview, extract and create archives safely"
  homepage "https://cozymacapps.com/cozyzip/"

  livecheck do
    url "https://cozymacapps.com/downloads/cozyzip/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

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
