cask "snaplite" do
  version "2.3.1"
  sha256 "1c4bc38aa4cfde046d27de88ed8ff4bd4745f16588433a10eefd684fa6547b10"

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
