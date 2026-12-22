cask "ip-purity-bar" do
  version "0.1.0"
  sha256 "36f35cdd65fca1f549764543b6a2cd14d550481f0ab195ea3c1d0dd87580a0fa"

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
