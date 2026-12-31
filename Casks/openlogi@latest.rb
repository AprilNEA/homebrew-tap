cask "openlogi@latest" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.1"
  sha256 arm:   "56571fbfbb1f1d6bd6165febeeb0c1b100fdf4ac76df22f349e412bdfcd294f0",
         intel: "ced73a938e93d7f13d6d019a1e16daf5e433b84622d86fb0ce9b302926386081"

  url "https://github.com/AprilNEA/OpenLogi/releases/download/v#{version}/OpenLogi-v#{version}-macos-#{arch}.dmg"
  name "OpenLogi"
  desc "Lightweight, local-first companion for Logitech HID++ peripherals"
  homepage "https://github.com/AprilNEA/OpenLogi"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: [
    "openlogi",
    "openlogi@beta",
  ]
  depends_on macos: :ventura

  app "OpenLogi.app"

  zap trash: [
    "~/.config/openlogi",
    "~/.local/share/openlogi",
    "~/Library/Caches/org.openlogi.openlogi",
    "~/Library/Preferences/org.openlogi.openlogi.plist",
    "~/Library/Saved Application State/org.openlogi.openlogi.savedState",
  ]
end
