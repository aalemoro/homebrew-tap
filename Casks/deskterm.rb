cask "deskterm" do
  version "2.1.0"
  sha256 "27feace3226611cf99988a2a48aba199c2527639cadf093f6612adad92e2a8a8"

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
