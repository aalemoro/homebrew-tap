# homebrew-tap

Casks for my macOS apps.

**[Rota](https://github.com/aalemoro/Rota)** — floating Apple Music widget with synced lyrics

```bash
brew install --cask aalemoro/tap/rota
```

**[Concha](https://github.com/aalemoro/Concha)** — a terminal that lives on the desktop, like a widget

```bash
brew install --cask aalemoro/tap/concha
```

Both apps are ad-hoc signed, so macOS blocks the first launch. Allow it with
`xattr -dr com.apple.quarantine /Applications/<App>.app` (Homebrew prints the
exact command after installing Concha).
