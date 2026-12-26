cask "concha" do
  version "1.0.1"
  sha256 "4598be8c96f4920b4d1cf14d9ab2166f05340d0208624580e51dc987ee2df5ec"

  url "https://github.com/aalemoro/Concha/releases/download/v#{version}/Concha-#{version}-macOS.zip"
  name "Concha"
  desc "Terminal that lives on the desktop like a widget"
  homepage "https://github.com/aalemoro/Concha"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Concha.app"

  zap trash: "~/Library/Preferences/io.github.aalemoro.concha.plist"

  caveats <<~EOS
    Concha is ad-hoc signed, so macOS blocks its first launch. Allow it with:
      xattr -dr com.apple.quarantine "#{appdir}/Concha.app"
  EOS
end
