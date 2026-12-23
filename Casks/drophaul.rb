cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.6"
  sha256 arm:   "327d526185a175ca3f2cf0da3970a09413c51be5d3795172397411b234d5e23b",
         intel: "0614854e10de3b1f3c761de1e2c3860640deda64d4e9a9e8e565a6b581d78240"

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
