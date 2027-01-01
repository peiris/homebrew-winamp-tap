cask "winamp" do
  version "1.0,33"
  sha256 "48b039fdbaef0b578c4ef2ac5f9c17691155809aa3109221f1c3d3bf797c47b0"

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
