cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.11"
  sha256 arm:   "c431cef7e4888c9022cb056212b1db1f9ba340a158b8fab5f721d51d603f6963",
         intel: "e5b2b0cead1e93cc72850afb5c57d19711b983e19a927dd7604b7f57d09e92fb"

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
