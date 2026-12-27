cask "ip-purity-bar" do
  version "0.2.7"
  sha256 "ecf0ef5179e047da043fff561b6a3c75cf05ade302f61458990ca597fc50c713"

  url "https://github.com/showchi/ip-purity-check/releases/download/v#{version}/IPPurityBar-#{version}.dmg"
  name "IP Purity Bar"
  desc "Menu bar app to check proxy IP purity and AI Agent readiness"
  homepage "https://github.com/showchi/ip-purity-check"

  depends_on macos: :ventura

  app "IPPurityBar.app"

  zap trash: [
    "~/Library/Application Support/IPPurityBar",
    "~/Library/Preferences/local.ip-purity-check.bar.plist",
  ]
end
