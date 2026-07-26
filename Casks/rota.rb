cask "rota" do
  version "2.3.0"
  sha256 "e69edd5792c9509751ea84071e6a82c2e50b5c29324818748430a07ee686abcf"

  url "https://github.com/aalemoro/Rota/releases/download/v#{version}/Rota-#{version}-macOS.zip"
  name "Rota"
  desc "Floating Apple Music widget with synced lyrics"
  homepage "https://aalemoro.github.io/Rota/"

  depends_on macos: ">= :sonoma"

  app "Rota.app"

  zap trash: [
    "~/Library/Caches/Rota",
    "~/Library/Group Containers/group.io.github.aalemoro.rota",
  ]
end
