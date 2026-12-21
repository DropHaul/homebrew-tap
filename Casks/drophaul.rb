cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.4"
  sha256 arm:   "e857eb51109d4d1f02629886fb829db27ee60341ba4a540903600f31df8adee4",
         intel: "3e8a870e9a9380d612e06b77f679573af87c9cdaf75731c50fe4621b67f8ec75"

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
