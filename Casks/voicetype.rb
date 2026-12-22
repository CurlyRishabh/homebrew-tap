cask "voicetype" do
  version "1.6"
  sha256 "360535c16740399de74ea677072c833a7534e562cf19b89ae5339e76c1c6ddc2"

  # The app only: the speech model comes from the voicetype-model cask.
  url "https://github.com/CurlyRishabh/VoiceType/releases/download/v#{version}/VoiceType-lite.dmg"
  name "VoiceType"
  desc "Private, offline voice typing (English, Hindi, Hinglish)"
  homepage "https://github.com/CurlyRishabh/VoiceType"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on cask: "curlyrishabh/tap/voicetype-model"

  app "VoiceType.app"

  uninstall quit: "dev.offline.voicetype.mac"
  zap trash: "~/Library/Containers/dev.offline.voicetype.mac"

  caveats <<~EOS
    First launch: if macOS blocks it, go to
      System Settings > Privacy & Security > Open Anyway
    The speech model (voicetype-model cask) lives in
      ~/Library/Application Support/VoiceType/Models
    and is kept across VoiceType updates.
  EOS
end
