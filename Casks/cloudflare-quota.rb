cask "cloudflare-quota" do
  version "0.1.1"
  sha256 "3dd2dcf9fdb58d0b29c1330e591bed1c492abd5f6b9835cd5fe2d4340b6e7d1c"

  url "https://github.com/showchi/cloudflare-quota/releases/download/v#{version}/CloudflareQuota-#{version}-arm64.dmg"
  name "Cloudflare Quota"
  desc "Menu bar app to monitor daily Cloudflare Workers and Pages Functions quota"
  homepage "https://github.com/showchi/cloudflare-quota"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Cloudflare Quota.app"

  zap trash: [
    "~/Library/Application Support/CloudflareQuota",
    "~/.cloudflare-quota",
    "~/Library/Preferences/app.cloudflare-quota.plist",
  ]
end
