cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "c37e38cce2e1de8b85cf1ebc01b2b7e8010d62f14b2e11d759bb7b7f99c25aa3",
         intel: "8f13429d59aae90cac4d3c8d6d858c8bd0d824419a38d2b3da6572cccd3d0794"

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
