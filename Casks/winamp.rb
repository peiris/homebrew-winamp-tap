cask "winamp" do
  version "1.0,30"
  sha256 "12d9ee5834c35a440f7456953eaa13fd7e8618237a8e6d407e0f05ca289b7fcf"

  url "https://assets.winampformac.com/winamp-#{version.csv.first}.dmg"
  name "Winamp for Mac"
  desc "Player for local music, YouTube and internet radio"
  homepage "https://winampformac.com/"

  livecheck do
    url "https://winampformac.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Winamp.app"
end
