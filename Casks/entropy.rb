cask "entropy" do
  version "0.8"
  sha256 "6ffdc19293e2facbcdd1d7a741898490c569f17adcdd08f3dbece822ea573681"

  url "https://github.com/ergohaven/entropy/releases/download/v#{version}/entropy-v#{version}-macos-universal.dmg"
  name "Entropy"
  desc "Configure programmable keyboards and input devices"
  homepage "https://github.com/ergohaven/entropy"

  depends_on :macos

  app "Entropy.app"

  caveats <<~EOS
    Entropy is self-signed and is not notarized by Apple.
    If macOS blocks the first launch, open System Settings > Privacy & Security
    and choose Open Anyway. Homebrew does not disable Gatekeeper or quarantine.
    Quit Entropy before upgrading. Existing layouts and settings are preserved.
  EOS
end
