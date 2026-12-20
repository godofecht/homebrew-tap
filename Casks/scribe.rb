cask "scribe" do
  version "0.13.1"
  sha256 "c5180c89aec1ec0c9b917eb10daf8aad918416b6fbc7d5dbd980c5d0418f6fe9"

  url "https://quilio.dev/downloads/Scribe-#{version}-macOS-arm64.dmg"
  name "Scribe"
  desc "Local push-to-talk dictation. Hold a key, speak, release"
  homepage "https://quilio.dev/scribe"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Scribe.app"

  zap trash: [
    "~/Library/Application Support/Scribe",
    "~/Library/Application Support/whispergo",
    "~/Library/LaunchAgents/com.quilio.scribe.login.plist",
    "~/Library/LaunchAgents/com.whispergo.login.plist",
  ]

  caveats <<~EOS
    Scribe runs free for 14 days on first launch, no account needed.
    After that, a license unlocks dictation, sold at
    https://quilio.dev/scribe.

    On first launch, grant Microphone, Accessibility, and Input
    Monitoring in System Settings, then relaunch the app.
  EOS
end
