cask "mcpctl" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"
  sha256 arm:   "620d1b08c7e2c88b9645453270a103a5f206f0eb017a5d64b009f2af625ca260",
         intel: "6eea65fdf7c68947b234000c92ee4772708a827a212f885b35b6c4de4836d522"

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
