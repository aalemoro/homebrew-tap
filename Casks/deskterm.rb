cask "deskterm" do
  version "2.0.0"
  sha256 "bb763c651ee882e99857287cb552d7c5c79e4648cd3447f9e8893baa2c5fa5ea"

  url "https://github.com/aalemoro/Deskterm/releases/download/v#{version}/Deskterm-#{version}-macOS.zip"
  name "Deskterm"
  desc "Terminal on the desktop as a widget, and one that slides out of the screen edge"
  homepage "https://github.com/aalemoro/Deskterm"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Deskterm.app"

  zap trash: "~/Library/Preferences/io.github.aalemoro.deskterm.plist"

  caveats <<~EOS
    Deskterm is ad-hoc signed, so macOS blocks its first launch. Allow it with:
      xattr -dr com.apple.quarantine "#{appdir}/Deskterm.app"
  EOS
end
