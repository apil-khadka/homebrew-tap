# Apil Khadka's Homebrew Tap

[![Test Homebrew tap](https://github.com/apil-khadka/homebrew-tap/actions/workflows/test.yml/badge.svg)](https://github.com/apil-khadka/homebrew-tap/actions/workflows/test.yml)

This is the personal Homebrew tap for applications and software packages built and published by [Apil Khadka](https://github.com/apil-khadka).

The GitHub repository is named `homebrew-tap`, so Homebrew exposes it as `apil-khadka/tap`.

## Install the tap

```bash
brew tap apil-khadka/tap
```

After adding the tap, install a package by name:

```bash
brew install <app>
```

Install a macOS application with its cask:

```bash
brew install --cask <app>
```

You can also use the explicit tap-qualified form:

```bash
brew install apil-khadka/tap/<app>
```

## Available applications

### GazeBreak

GazeBreak is a quiet macOS menu-bar timer for healthier screen breaks.

```bash
brew install --cask gazebreak
```

- Current version: `0.1.7`
- Requires macOS 13 or later
- Current release: [GazeBreak self-v0.1.7](https://github.com/apil-khadka/gazebreak/releases/tag/self-v0.1.7)
- Current release architecture: universal (`arm64` and `x86_64`)
- This is an experimental, self-signed build and is not Gatekeeper-trusted.

### PrivyLock

PrivyLock is a macOS menu-bar app locker using Touch ID or Mac password authentication.

```bash
brew install --cask privylock
```

- Current version: `1.0.2`
- Requires macOS 12 or later
- Current release: [PrivyLock v1.0.2](https://github.com/apil-khadka/PrivyLock/releases/tag/v1.0.2)
- Current release architecture: universal (`arm64` and `x86_64`)

The current application releases are ad-hoc signed. macOS may require approval the first time an application is opened. Future releases should use Developer ID signing and notarization for a smoother Gatekeeper experience.

## Repository layout

- `Formula/` contains CLI applications and other software packages installed with `brew install`.
- `Casks/` contains macOS applications distributed as `.app`, `.dmg`, or `.pkg` packages and installed with `brew install --cask`.
- `.github/workflows/test.yml` validates the tap on macOS for pushes and pull requests.
- `.github/workflows/update-casks.yml` checks for new stable application releases.
- `scripts/update-casks.rb` updates release URLs, versions, architecture constraints, and SHA-256 checksums.

Formulae and casks point to versioned GitHub Release assets in their respective application repositories. Checksums are pinned in each cask so the downloaded artifact must match the expected release asset.

## Automatic cask updates

The `Update application casks` workflow runs daily and can also be started manually. It:

1. Reads the highest matching release version from each application repository.
2. Uses GazeBreak's `self-vX.Y.Z` experimental channel and stable `vX.Y.Z` releases for other applications.
3. Downloads each supported macOS artifact and verifies its SHA-256 checksum.
4. Updates the relevant cask only when a release changes.
5. Commits verified cask updates directly to `main`.

The workflow commits updates only after downloading the selected release asset and verifying its SHA-256 checksum.

## Security

This repository uses Dependabot for GitHub Actions updates, secret scanning with push protection, and Homebrew validation in GitHub Actions. See [SECURITY.md](SECURITY.md) for vulnerability reporting instructions.

## License

The tap metadata, scripts, and repository configuration are licensed under the [MIT License](LICENSE). The applications distributed by this tap remain subject to the licenses of their respective application repositories.
