# BardSec Homebrew Tap

Homebrew formulae for BardSec security tools.

## Usage

```bash
brew tap bardsec/tap
brew trust bardsec/tap
```

Homebrew 7 and later only load casks from taps you've trusted, so run `brew trust` once after tapping.

### PCAP Detective

Desktop threat hunter — analyze packet captures with visual dashboards.

```bash
brew install --cask pcap-detective
```

### Firewall Analyzer

Offline firewall config analyzer — visualize rule conflicts, shadowing, and overly permissive rules.

```bash
brew install --cask firewall-analyzer
```

### Transcribe

On-device meeting transcription for Teams, Zoom, Webex and Google Meet. Requires macOS 27 on Apple silicon.

```bash
brew install --cask bardsec-transcribe
```

The cask is named `bardsec-transcribe` because Homebrew already has an unrelated `transcribe` cask. Downloads and release notes: [BardSec/transcribe-releases](https://github.com/BardSec/transcribe-releases).

