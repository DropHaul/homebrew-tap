cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.9"
  sha256 arm:   "85b5163b9ab2f87a4e74ac5484628bb340fac924b67cef96bd633e360f885222",
         intel: "043ce0e27ec6a670cc3395d6d9819133f3884f5292f0f134f416fe2e8f4cb32c"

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
