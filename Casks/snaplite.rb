cask "snaplite" do
  version "2.0.0"
  sha256 "4f6b76d9ce15b4287660f26d9b316972ded5f6163f1a84b3124fdb88c700d9c5"

  url "https://github.com/nhutruong-struct/snap-lite/releases/download/v#{version}/SnapLite-#{version}-macos-arm64.dmg",
      verified: "github.com/nhutruong-struct/snap-lite/"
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
