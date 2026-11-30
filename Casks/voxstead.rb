cask "voxstead" do
  version "0.4.0"
  sha256 "5a069c13b7e6641d0e81e1609be117b0a016664f4a1925ced043a8aa261bd8ff"

  url "https://github.com/TriHerm/voxstead/releases/download/v#{version}/Voxstead-#{version}-arm64.dmg"
  name "Voxstead"
  desc "Live captions, call assistance, meeting notes, and voice dictation"
  homepage "https://github.com/TriHerm/voxstead"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Voxstead.app"

  caveats <<~EOS
    Voxstead uses an ad hoc signature and has not been notarized by Apple.
    If macOS blocks the first launch and you trust this release, open
    System Settings > Privacy & Security and select Open Anyway for Voxstead.
  EOS
end
