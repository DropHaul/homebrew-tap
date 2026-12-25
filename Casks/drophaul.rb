cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.8"
  sha256 arm:   "4a3ce26504f0e25fd7980e0fa0ac27b3aea53d4db6d21396b3c58345d2bc893f",
         intel: "470bd585edb3846db45d49e1393cbb39e0a53777d8854a8cea96b5637156b44a"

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
