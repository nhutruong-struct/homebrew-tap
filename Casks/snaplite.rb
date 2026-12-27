cask "snaplite" do
  version "2.0.1"
  sha256 "8fb513340f911045eafd764251131d06e6e71a3ba22662de404e77c8484bfac8"

  url "https://github.com/nhutruong-struct/snap-lite/releases/download/v#{version}/SnapLite-#{version}-macos-arm64.dmg"
  name "SnapLite"
  desc "Capture, mark up and record the screen"
  homepage "https://nhutruong-struct.github.io/snap-lite/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SnapLite.app"

  uninstall quit: "io.github.nhutruong-struct.SnapLite"

  zap trash: [
    "~/Library/Application Support/SnapLite",
    "~/Library/Preferences/io.github.nhutruong-struct.SnapLite.plist",
  ]
end
