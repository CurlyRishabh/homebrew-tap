cask "voicetype" do
  version "1.3"
  sha256 "f741b903fbf5c4c940a0e6ec238770124ca907b76b751790d6c75d0bfb7d1811"

  url "https://github.com/CurlyRishabh/VoiceType/releases/download/v#{version}/VoiceType.dmg"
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
