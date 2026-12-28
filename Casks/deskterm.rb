cask "deskterm" do
  version "2.2.0"
  sha256 "84697635cdbc777926ba9872f47ef1cced90a1f359fe218f4add7007bdbf0436"

  url "https://github.com/aalemoro/Deskterm/releases/download/v#{version}/Deskterm-#{version}-macOS.zip"
  name "Deskterm"
  desc "Terminal on the desktop as a widget, and one that grows out of the screen edge"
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
