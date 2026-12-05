cask "computer-history" do
  version "1"
  sha256 "f4497cf99523179b1c66714336cc2156ca4501ce56915b43440bbc488560c304"

  url "https://github.com/tomdai/computer-history/releases/download/v#{version}/Computer-History-#{version}.zip"
  name "Computer History"
  desc "Records the screen and makes it searchable"
  homepage "https://github.com/tomdai/computer-history"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Computer History.app"

  uninstall quit: "com.tngfn.computer-history"

  zap trash: [
    "~/Library/Application Support/com.tngfn.computer-history",
    "~/Library/Caches/com.tngfn.computer-history",
    "~/Library/HTTPStorages/com.tngfn.computer-history",
    "~/Library/Preferences/com.tngfn.computer-history.plist",
    "~/Library/Saved Application State/com.tngfn.computer-history.savedState",
  ]
end
