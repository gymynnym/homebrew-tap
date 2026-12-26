# Homebrew Tap

A [Homebrew](https://brew.sh) tap for packages maintained by `gymynnym`:

- **[avash](https://github.com/gymynnym/avash)** (formula, macOS and Linux): Go CLI program that updates avatars automatically across supported providers based on configured events.
- **[Rorotify](https://github.com/gymynnym/rorotify)** (cask, Apple Silicon Macs): Native Spotify desktop client built with Rust and GPUI.

## Installation

Add the tap first:

```sh
brew tap gymynnym/tap
```

### avash

```sh
brew trust --formula gymynnym/tap/avash
brew install gymynnym/tap/avash
```

### Rorotify

```sh
brew trust --cask gymynnym/tap/rorotify
brew install --cask gymynnym/tap/rorotify
```

## Updates

```sh
brew update
brew upgrade gymynnym/tap/avash
brew upgrade --cask gymynnym/tap/rorotify
```

The update workflow checks stable releases and updates formula and cask versions and SHA-256 checksums automatically.
For Rorotify, server releases and prereleases are excluded. You can also run the workflow manually from GitHub Actions.
