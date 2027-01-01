cask "winamp" do
  version "1.0,34"
  sha256 "0c84a039b28cb99208616b9e35b0629e2d9ed2578ec8d50aa494434a117bf3ab"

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
