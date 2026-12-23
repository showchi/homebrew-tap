cask "ip-purity-bar" do
  version "0.2.4"
  sha256 "7c4adbb31dc9e998fc91636c8a9137650e7b29770523771ab8316ec0a9718083"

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
