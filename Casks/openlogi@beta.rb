cask "openlogi@beta" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.2-beta.71"
  sha256 arm:   "ab7ff972b3f8b1238d5aa891ed36cd30d7ac4e6d739364866016136ae4726d71",
         intel: "dc42fd5202249a3e83acf9eb8b8554c7daff6e3c236a74cc9330dc0335ef45af"

  url "https://github.com/AprilNEA/OpenLogi/releases/download/v#{version}/OpenLogi-v#{version}-macos-#{arch}.dmg"
  name "OpenLogi"
  desc "Lightweight, local-first companion for Logitech HID++ peripherals"
  homepage "https://github.com/AprilNEA/OpenLogi"

  livecheck do
    url "https://updates.openlogi.org/channels/beta/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "openlogi",
    "openlogi@latest",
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
