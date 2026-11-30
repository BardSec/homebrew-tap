# Token is "bardsec-transcribe": homebrew/cask already has "transcribe"
# (Transcribe!, a music transcription app).
cask "bardsec-transcribe" do
  version "0.6.0"
  sha256 "1365a542ef4ef5f6123ea47043280d85d7d270d357d33ecd5afb86bb6df12fcc"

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
