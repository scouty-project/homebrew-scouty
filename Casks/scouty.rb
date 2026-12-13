cask "scouty" do
  arch arm: "-arm64"

  version "1.0.1"
  sha256 arm:   "e71145b0f76502697f837216743e63a1898db2beee1190b21ff3f7bc56077d0a",
         intel: "566eb48adb635fb399c57cfac08d3716837646aa39a7f9a531e6c377c3ee5ec1"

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
