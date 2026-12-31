cask "winamp" do
  version "1.0,28"
  sha256 "ec5ac9bfca35614dae1f5af48a9f776b5be943ba62a6fecfdacda135bbc6c4c1"

  url "https://assets.winampformac.com/winamp-#{version.csv.first}.dmg",
      verified: "assets.winampformac.com/"
  name "Winamp for Mac"
  desc "Player for local music, YouTube and internet radio"
  homepage "https://winampformac.com/"

  livecheck do
    url "https://winampformac.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Winamp.app"
end
