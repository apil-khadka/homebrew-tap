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
- `privylock` — PrivyLock, an Apple Silicon macOS menu-bar app locker.

The current releases are arm64-only. Future releases may expand hardware support as the application repositories publish additional builds.
