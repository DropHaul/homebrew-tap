cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.3"
  sha256 arm:   "c922cbd30ba8ff3ab57f75b1e3e6b83cce5bffe8fcbcb9c5ddd6d047d21e24e8",
         intel: "a81f429c4f53e97cc8c7ae87d8359085fcde3f68c0a7e35d7d3268673956e0e5"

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
