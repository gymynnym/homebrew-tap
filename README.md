# Homebrew Tap

A [Homebrew](https://brew.sh) tap for installing [Rorotify](https://github.com/gymynnym/rorotify) on Apple Silicon Macs.

## Installation

```sh
brew tap gymynnym/tap
brew trust --cask gymynnym/tap/rorotify
brew install --cask gymynnym/tap/rorotify
```

## Updates

```sh
brew update
brew upgrade --cask gymynnym/tap/rorotify
```

The update workflow checks stable client releases and updates the cask version and SHA-256 automatically.
Server releases and prereleases are excluded. You can also run the workflow manually from GitHub Actions.
