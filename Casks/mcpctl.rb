cask "mcpctl" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:   "d6ab5a2904e446cbb4c94eff15cbf8430a4448ea3ba7659449d697d349927711",
         intel: "55f8805cb57842ea2056adc8792a7d49ae7172bc6dab558effc80a379eb4b399"

  url "https://github.com/hoanglong2311/mcpgw/releases/download/v#{version}/mcpctl_v#{version}_darwin_#{arch}.tar.gz"
  name "mcpctl"
  desc "Local MCP gateway daemon and macOS menu bar app"
  homepage "https://github.com/hoanglong2311/mcpgw"

  depends_on macos: ">= :ventura"

  binary "mcpctl_v#{version}_darwin_#{arch}/mcpctl"
  app "mcpctl_v#{version}_darwin_#{arch}/mcpctl-tray.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/mcpctl-tray.app"],
                   sudo: false
  end

  uninstall launchctl: "local.mcpctl"

  caveats <<~EOS
    Quick start:
      mkdir -p ~/.config/mcpctl
      curl -fsSL https://raw.githubusercontent.com/hoanglong2311/mcpgw/main/config.example.toml -o ~/.config/mcpctl/config.toml
      chmod 600 ~/.config/mcpctl/config.toml
      mcpctl daemon install
      open /Applications/mcpctl-tray.app
  EOS
end
