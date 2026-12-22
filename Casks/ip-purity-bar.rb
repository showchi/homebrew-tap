cask "ip-purity-bar" do
  version "0.2.0"
  sha256 "5a1bd78611e536e062fcada4970ebbbd84e4266719c7b8dc4643301c5a239271"

  url "https://github.com/showchi/ip-purity-check/releases/download/v#{version}/IPPurityBar-#{version}.dmg"
  name "IP Purity Bar"
  desc "Menu bar app to check proxy IP purity and AI Agent readiness"
  homepage "https://github.com/showchi/ip-purity-check"

  depends_on macos: ">= :ventura"

  app "IPPurityBar.app"

  zap trash: [
    "~/Library/Application Support/IPPurityBar",
    "~/Library/Preferences/local.ip-purity-check.bar.plist",
  ]
end
