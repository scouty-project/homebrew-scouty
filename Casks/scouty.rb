cask "scouty" do
  arch arm: "-arm64"

  version "1.0.2"
  sha256 arm:   "d099705c6f5f449dd193b998b48a6a56e5aeaed0987823afbae59e8c4c50d131",
         intel: "9b3001489b408ef031ca26ca2c5003849edd8ef89f76a2d44fc4aabc8eb693fc"

  url "https://scoutyapp.it/download/desktop/Scouty-#{version}#{arch}.dmg"
  name "Scouty"
  desc "Scouting e statistiche di pallavolo"
  homepage "https://scoutyapp.it/"

  livecheck do
    url "https://scoutyapp.it/download/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on :macos

  app "Scouty.app"

  zap trash: [
    "~/Library/Application Support/Scouty",
    "~/Library/Preferences/it.scoutyapp.desktop.plist",
    "~/Library/Saved Application State/it.scoutyapp.desktop.savedState",
  ]
end
