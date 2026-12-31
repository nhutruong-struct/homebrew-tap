cask "snaplite" do
  version "2.1.0"
  sha256 "ab7c607fe58624a2ba84e2d810fdaf4b448ae038b59ff81debf1e2087a39a095"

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
