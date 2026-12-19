# homebrew-tap

Homebrew tap for [`mcpctl`](https://github.com/hoanglong2311/mcpgw) — a local MCP gateway daemon and macOS menu bar app.

## Install

```sh
brew install hoanglong2311/tap/mcpctl
```

This installs both:
- `mcpctl` CLI binary (into your Homebrew `bin` directory)
- `mcpctl-tray.app` (into `/Applications`)

## Upgrade

```sh
brew upgrade --cask mcpctl
```

## Uninstall

```sh
mcpctl daemon uninstall
brew uninstall --cask mcpctl
```
