cask "openlogi@beta" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.2-beta.332"
  sha256 arm:   "11f23d4cbf1f1d8fab0bc9935adcb129cf60ea8da714fc778353137b53d31eac",
         intel: "4f76728a42ea95e94875d218fca48f56fbcf43b30e371dcd0efd6ed4fa060774"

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
