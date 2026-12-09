cask "scribe" do
  version "0.11.0"
  sha256 "908c5319ab6325f9b5a9110b16ee802650e1cc05fa13c1ccc6df0652dba62912"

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
