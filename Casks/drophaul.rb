cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.3"
  sha256 arm:   "06ea72dfb0c896367666e6fb2219ef6984ce6c57a1835273e763d08ccb34d975",
         intel: "61b052f62a94a808a7b57146977e50a90b0100403804a8e7dfb4074725cc2a06"

  url "https://github.com/DropHaul/homebrew-tap/releases/download/v#{version}/DropHaul-#{version}-mac-#{arch}.dmg"
  name "DropHaul"
  desc "Portable sanitation dispatch, routing, billing, and field service desktop app"
  homepage "https://www.drophaul.app/download"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "DropHaul.app"

  zap trash: [
    "~/Library/Application Support/DropHaul",
    "~/Library/Caches/com.drophaul.desktop",
    "~/Library/Preferences/com.drophaul.desktop.plist",
    "~/Library/Saved Application State/com.drophaul.desktop.savedState",
  ]
end
