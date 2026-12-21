cask "ai-limit" do
  version "0.1.8"
  sha256 "2fb0ffcccd37f3a8f69f59884e2e699dddb6a309688ab54961a5fbaf6ccc4b54"

  url "https://github.com/hoanglong2311/AI-limit/releases/download/v#{version}/AI-limit-#{version}-universal.dmg"
  name "AI Limit"
  desc "Native macOS menu bar app for tracking AI usage limits and balances"
  homepage "https://github.com/hoanglong2311/AI-limit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "AI-limit.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/AI-limit.app"],
                   must_succeed: false
  end

  uninstall quit: "com.hoanglong2311.ailimit"

  zap trash: [
    "~/Library/Application Support/AI-limit",
    "~/Library/Preferences/com.hoanglong2311.ailimit.plist",
  ]
end
