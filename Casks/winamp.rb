cask "winamp" do
  version "1.0,31"
  sha256 "8c77348b26e0e65254ce093eb97e716e06db42f7de5d031c1cdef60f3060da66"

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
