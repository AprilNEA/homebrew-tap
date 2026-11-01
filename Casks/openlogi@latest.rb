cask "openlogi@latest" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.20"
  sha256 arm:   "1cc8ae017cc40207d51647b263e0e3be9dccc8398889adf6081314a6d60d948d",
         intel: "31b71533a339d33d2b6f4c535800fd896c64c803e0169c8ba4d019598cc3ff15"

  url "https://github.com/AprilNEA/OpenLogi/releases/download/v#{version}/OpenLogi-v#{version}-macos-#{arch}.dmg"
  name "OpenLogi"
  desc "Lightweight, local-first companion for Logitech HID++ peripherals"
  homepage "https://github.com/AprilNEA/OpenLogi"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "openlogi"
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
