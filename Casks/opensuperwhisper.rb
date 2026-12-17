cask "opensuperwhisper" do
  arch arm: "arm64", intel: "x86_64"

  version "0.15.6"

  on_arm do
    sha256 "1d749097192207a745d747a7424067f4d07cbb78732f23e6e24586c248130a98"
  end
  on_intel do
    sha256 "3e5bc66fb62426756dad375abb5612337cf3f62aa5d32e51c9c73b720c95322f"
  end

  url "https://github.com/my-monkeys/OpenSuperWhisper/releases/download/v#{version}/OpenSuperWhisper-#{arch}-#{version}.dmg"
  name "OpenSuperWhisper"
  desc "macOS dictation with local Whisper/Parakeet transcription"
  homepage "https://github.com/my-monkeys/OpenSuperWhisper"

  deprecate! date: "2026-11-16", because: "was renamed", replacement_cask: "my-monkeys/tap/openmonkeywhisper"

  conflicts_with cask: "openmonkeywhisper"
  depends_on macos: :sonoma

  app "OpenSuperWhisper.app"
  binary "#{appdir}/OpenSuperWhisper.app/Contents/MacOS/OpenSuperWhisper", target: "opensuperwhisper"

  zap trash: [
    "~/Library/Application Support/fr.my-monkey.opensuperwhisper",
    "~/Library/Preferences/fr.my-monkey.opensuperwhisper.plist",
    "~/Library/Caches/fr.my-monkey.opensuperwhisper",
    "~/Library/Application Support/FluidAudio",
  ]
end
