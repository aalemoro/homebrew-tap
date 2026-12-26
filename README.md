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

Recent Homebrew versions refuse casks from a tap you haven't trusted yet: run
the `brew trust` command Homebrew prints, then repeat the install.

Both apps are ad-hoc signed, so macOS blocks the first launch. Allow it with
`xattr -dr com.apple.quarantine /Applications/<App>.app` (Homebrew prints the
exact command after installing Concha).
