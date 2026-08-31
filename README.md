# Personal Homebrew Tap

This is my personal [Homebrew](https://brew.sh/) tap for applications and software packages that I build and publish on GitHub.

## Installation

Add the tap:

```bash
brew tap <github-username>/tap
```

Applications can then be installed by name:

```bash
brew install <app>
```

macOS applications can be installed as casks:

```bash
brew install --cask <app>
```

The explicit tap-qualified form is also supported:

```bash
brew install <github-username>/tap/<app>
```

Replace `<github-username>` and `<app>` with the appropriate values.

## Repository layout

- `Formula/` is for CLI applications and other software packages distributed as Homebrew formulae.
- `Casks/` is for macOS applications distributed as `.app`, `.dmg`, or `.pkg` packages.

Formulae and casks in this repository will point to versioned GitHub Releases from their respective application repositories.

## Available applications

- `gazebreak` — GazeBreak, an Apple Silicon macOS menu-bar timer for screen breaks.
- `privylock` — PrivyLock, a universal macOS menu-bar app locker.

GazeBreak's current release is arm64-only. PrivyLock `v1.0.1` is a universal arm64/x86_64 release. Future releases may expand or change hardware support as the application repositories publish additional builds.

The `Update application casks` workflow checks the latest stable releases daily and can also be started manually. It verifies downloaded checksums, updates cask metadata, and opens a pull request for review; draft, prerelease, and non-semver tags are ignored.
