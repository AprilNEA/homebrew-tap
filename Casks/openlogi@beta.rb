cask "openlogi@beta" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.2-beta.57"
  sha256 arm:   "221e3230467bb6765c89515f80e5a8e3ee1f1fd00907a9436753e6eedeae4956",
         intel: "ade17b2aab6ddf8f7cc50caad054fff6b6e92fbb9c07cc6930f8e44e20364626"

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
