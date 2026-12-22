cask "ip-purity-bar" do
  version "0.2.1"
  sha256 "12465be084a5be21743a562d96d93b4dce4b7460f352a192a2a1bce9bd5cb784"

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
