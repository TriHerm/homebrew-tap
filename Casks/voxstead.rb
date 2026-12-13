cask "voxstead" do
  version "0.5.0"
  sha256 "f202bc0b48e13704fc28e52713b38757d08cc81cc187733b910a0e572036cf26"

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
