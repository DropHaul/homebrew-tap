cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.5"
  sha256 arm:   "3d98d2685a40e3953af5075f938ec8b956a6c67eb54f632d1d2bd14af3caff7d",
         intel: "3166539efb073136dde96f3a5f9b57895110ad11b402928ebe8597e9afb36a8d"

  url "https://github.com/drophaul/homebrew-tap/releases/download/v#{version}/DropHaul-#{version}-mac-#{arch}.dmg"
  name "DropHaul"
  desc "Portable sanitation dispatch, routing, billing, and field service desktop app"
  homepage "https://www.drophaul.app/download"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "DropHaul.app"

  zap trash: [
    "~/Library/Application Support/DropHaul",
    "~/Library/Caches/com.drophaul.desktop",
    "~/Library/Preferences/com.drophaul.desktop.plist",
    "~/Library/Saved Application State/com.drophaul.desktop.savedState",
  ]
end
