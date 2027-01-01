cask "winamp" do
  version "1.0,35"
  sha256 "c746a9593c8e51d2bf21cead12e2e902a65b3b2817bc0a3daa5ed0fdf01bf197"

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
