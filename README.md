# CozyMacApps (Cozy Mac Apps) — Homebrew Tap

Official Homebrew casks for **[CozyMacApps (Cozy Mac Apps)](https://cozymacapps.com)** — calm, careful native macOS utilities built in Swift by two security engineers in Australia.

## Install CozyZip

```bash
brew tap cozymacappsorg/tap
brew trust cozymacappsorg/tap      # Homebrew only loads casks from taps you trust
brew install --cask cozyzip
```

| Cask | App |
|---|---|
| `cozyzip` | **[CozyZip for Mac](https://cozymacapps.com/cozyzip/)**: preview ZIP, RAR, 7z, TAR and 30+ archive formats before extracting, spot unexpected scripts with Safety Check, create AES-256 encrypted archives, and automate via Terminal CLI and 28 local MCP tools. |

- **Download & checksums:** https://cozymacapps.com/cozyzip/download/
- **Terminal & MCP docs:** https://cozymacapps.com/cozyzip/docs/
- **Safety & privacy:** https://cozymacapps.com/safety/
- **Compare Mac archive apps:** https://cozymacapps.com/compare/

CozyZip updates itself through **Check for Updates…**, so `brew upgrade` leaves it alone unless you run `brew upgrade --greedy`. `brew uninstall --zap --cask cozyzip` also removes CozyZip's settings and caches; your licence, which is shared by every CozyMacApps app, stays.

## Updating a cask (maintainers)

Each CozyZip release changes `version` and `sha256` in `Casks/cozyzip.rb`. The SHA-256 is the published `CozyZip-<version>.dmg.sha256` on cozymacapps.com. Check with:

```bash
brew style Casks/cozyzip.rb
brew audit --cask --strict --online cozymacappsorg/tap/cozyzip
```
