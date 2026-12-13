# homebrew-tap

Homebrew tap for [expense-simplified](https://github.com/harshjoeyit/expense-simplified).

## Install

```bash
brew install --cask harshjoeyit/tap/expsim
```

If macOS Gatekeeper blocks the first launch (unsigned build):

```bash
xattr -dr com.apple.quarantine /Applications/expsim.app
```

## Upgrade

```bash
brew update
brew upgrade --cask expsim
```

## Uninstall

```bash
brew uninstall --cask expsim
```

Uninstalling keeps your data and logs in `~/.expense-simplified/`.

## Releasing a New Version

1. Publish a `v*.*.*` release in `harshjoeyit/expense-simplified`.
2. Copy the version (without leading `v`) and the SHA-256 from `expense-simplified-<version>-macos-arm64.tar.gz.sha256`.
3. Update `version` and `sha256` in `Casks/expsim.rb`.
4. Commit and push to `main`.
