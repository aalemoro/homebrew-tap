cask "concha" do
  version "1.0.0"
  sha256 "8025b6c798f82e95b28516ae0766d2f8812c526251f3d52eed6c73dc2c37870f"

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
