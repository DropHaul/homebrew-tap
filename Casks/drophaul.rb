cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.10"
  sha256 arm:   "7e88cb40de558fd435d785bfcb798f55e6bac2f6a18e3a4068017543fd5ad446",
         intel: "f6408ed63a2d8a866aef69e44e800685aebe541c00e166c5c25e00d9e7509999"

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
