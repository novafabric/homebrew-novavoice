cask "novavoice" do
  version "0.2.0"
  sha256 "c6c967eb80b75f0047008f5f8571994ba9236541b6627a1ffed4b27153eb879d"

  url "https://github.com/novafabric/novavoice/releases/download/v#{version}/NovaVoice-#{version}.dmg",
      verified: "github.com/novafabric/novavoice/"
  name "NovaVoice"
  desc "Local, offline voice dictation — hold a key, speak, release"
  homepage "https://github.com/novafabric/novavoice"

  # livecheck do
  #   url :url
  #   strategy :github_latest
  # end

  app "NovaVoice.app"

  # The daemon is a launchd LaunchAgent under com.novavoice.daemon; tear it
  # down on uninstall before files vanish.
  uninstall quit:      "com.novavoice.app",
            launchctl: "com.novavoice.daemon"

  zap trash: [
    "~/Library/Application Support/novavoice",
    "~/Library/Caches/novavoice",
    "~/Library/Logs/novavoice",
    "~/Library/LaunchAgents/com.novavoice.daemon.plist",
  ]

  caveats <<~EOS
    NovaVoice listens for the dictation hotkey using macOS's Accessibility
    API. After install, grant access in:

        System Settings → Privacy & Security → Accessibility → NovaVoice

    On first dictation, macOS will also prompt for Microphone access. Allow it.

    Default hotkey: Right Option. Configurable in:
        ~/Library/Application Support/novavoice/config.toml

    This is an unsigned developer preview. If macOS refuses to launch the
    app, right-click NovaVoice.app and choose Open the first time.
  EOS
end
