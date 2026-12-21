# homebrew-tap

Homebrew tap for:

| Cask | Description | Source |
|---|---|---|
| `mcpctl` | Local MCP gateway daemon and macOS menu bar app | [hoanglong2311/mcpgw](https://github.com/hoanglong2311/mcpgw) |
| `ai-limit` | Native macOS menu bar app for tracking AI usage limits and balances | [hoanglong2311/AI-limit](https://github.com/hoanglong2311/AI-limit) |
| `rusty-teams` | Native Microsoft Teams chat client (community fork of [danieldaeschle/rusty-teams](https://github.com/danieldaeschle/rusty-teams), MIT) | [hoanglong2311/rusty-teams](https://github.com/hoanglong2311/rusty-teams) |

Casks are bumped automatically by each project's release workflow.

## mcpctl

```sh
brew install hoanglong2311/tap/mcpctl
```

This installs both:
- `mcpctl` CLI binary (into your Homebrew `bin` directory)
- `mcpctl-tray.app` (into `/Applications`)

Upgrade and uninstall:

```sh
brew upgrade --cask mcpctl

mcpctl daemon uninstall
brew uninstall --cask mcpctl
```

## rusty-teams

Requires macOS 14 (Sonoma) or later on Apple Silicon.

```sh
brew install --cask hoanglong2311/tap/rusty-teams
```

The app is ad-hoc signed (not notarized), so the cask clears `com.apple.quarantine` after install and the first launch is not blocked by Gatekeeper.

Upgrade and uninstall:

```sh
brew upgrade --cask rusty-teams
brew uninstall --cask rusty-teams

# Also remove app data (sign-in cache, settings)
brew uninstall --cask --zap rusty-teams
```

This is an unofficial community build, not affiliated with Microsoft or the upstream author.

## ai-limit

Requires macOS 13 (Ventura) or later (Apple Silicon or Intel, universal binary).

```sh
brew install --cask hoanglong2311/tap/ai-limit
```

The app is ad-hoc signed (not notarized), so the cask clears `com.apple.quarantine` after install and the first launch is not blocked by Gatekeeper.

Upgrade and uninstall:

```sh
brew upgrade --cask ai-limit
brew uninstall --cask ai-limit

# Also remove settings
brew uninstall --cask --zap ai-limit
```
