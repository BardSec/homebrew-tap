# Token is "bardsec-transcribe": homebrew/cask already has "transcribe"
# (Transcribe!, a music transcription app).
cask "bardsec-transcribe" do
  version "0.6.2"
  sha256 "f21e981ee3e6159dcc421b6bcca097a5aae20d37c5cf31b0cef11143902d7b14"

  url "https://github.com/BardSec/transcribe-releases/releases/download/v#{version}/Transcribe-#{version}.dmg"
  name "Transcribe"
  desc "On-device meeting transcription for Teams, Zoom, Webex and Google Meet"
  homepage "https://github.com/BardSec/transcribe-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Transcribe.app"

  # Transcripts in ~/Documents/Transcripts are the user's records and are
  # never removed.
  zap trash: [
    "~/Library/Application Support/Transcribe",
    "~/Library/Logs/Transcribe",
    "~/Library/Preferences/com.bardsec.transcribe.plist",
  ]
end
