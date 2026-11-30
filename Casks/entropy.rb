cask "entropy" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7"
  sha256 arm:   "30f55673a22cc2a79a708a5249773bf0ef264d178997f926975736cd2055b258",
         intel: "4ca1d12404b950e7050a5e35e73e9b25c70d4b4f6a91850aa14741f98738a312"

  url "https://github.com/ergohaven/entropy/releases/download/v#{version}/entropy-v#{version}-macos-#{arch}.dmg"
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
