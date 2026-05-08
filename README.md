# Homebrew tap for NovaVoice

[NovaVoice](https://github.com/novafabric/novavoice) is local, offline voice
dictation: hold a key, speak, release — text appears in the focused app.
No cloud, no GPU.

## Install

```sh
brew tap novafabric/novavoice
brew install --cask novavoice
```

After install, grant **Accessibility** in *System Settings → Privacy & Security
→ Accessibility → NovaVoice* and **Microphone** when first prompted. Default
hotkey: **Right Option**.

## Notes

- v0 is an unsigned developer preview. macOS Gatekeeper may warn on first
  launch — open the app via right-click → Open the first time. Signing /
  notarisation lands before public beta.
- Updating: `brew update && brew upgrade --cask novavoice`.
- Uninstall: `brew uninstall --cask novavoice`. Add `--zap` to also remove
  config / cache / logs / launchd plist.

## License

The Cask formula is Apache 2.0, same as NovaVoice itself. See the upstream
[LICENSE](https://github.com/novafabric/novavoice/blob/main/LICENSE).
