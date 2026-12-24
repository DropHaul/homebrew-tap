cask "drophaul" do
  arch arm: "arm64", intel: "x64"

  version "1.3.7"
  sha256 arm:   "e85eea2d56c999a4dafcc20671d64f831fa91574c7cc2f574c80588520a27788",
         intel: "43d49b002eff455a42db184b28e842dbaae994bbdd5a468d0ac755f82a5f3e1c"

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
