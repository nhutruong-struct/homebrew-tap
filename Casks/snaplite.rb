cask "snaplite" do
  version "2.3.0"
  sha256 "876070ad4f44f477b8f4c0090772be14cd59af330fd3e67238dfda8d1fee7acd"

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
