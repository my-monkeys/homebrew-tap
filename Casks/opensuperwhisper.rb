cask "opensuperwhisper" do
  arch arm: "arm64", intel: "x86_64"

  version "0.15.7"

  on_arm do
    sha256 "e08326d2e6745665dd3efb53ba9ff44441b73747ce0e82f56723fa135aae970d"
  end
  on_intel do
    sha256 "112e390cb872950fa5f5e2ebb21cd0a3bf69529d5accb808ea92470585e998f8"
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
