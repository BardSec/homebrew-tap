# Token is "bardsec-transcribe": homebrew/cask already has "transcribe"
# (Transcribe!, a music transcription app).
cask "bardsec-transcribe" do
  version "0.6.3"
  sha256 "16e7a42655fb57d37606ab4202c3f9b78093aee9ae0e1702dc423aded1cd3cec"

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
