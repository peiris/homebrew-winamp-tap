cask "winamp" do
  version "1.0,32"
  sha256 "ab37f7eba8a9f62911377630fcce4e8fdb07d155c4863fe3c9ad0e3dc127b2bf"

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
