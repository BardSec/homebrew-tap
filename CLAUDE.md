# Homebrew Tap

Homebrew formulae repository for BardSec tools (PCAP Detective, Firewall Analyzer, Transcribe).

## Structure

```
Casks/
  pcap-detective.rb       # PCAP Detective cask definition
  firewall-analyzer.rb    # Firewall Analyzer cask definition
  bardsec-transcribe.rb   # Transcribe cask (token avoids homebrew/cask's "transcribe");
                          # DMGs come from the public BardSec/transcribe-releases repo
```

## How It Works

- This repo acts as a Homebrew tap source
- Cask definitions reference binary releases from GitHub
- Users install via: `brew tap bardsec/tap && brew trust bardsec/tap && brew install --cask <tool>`
  (Homebrew 7+ refuses casks from untrusted taps)
- Each cask specifies: download URL, SHA256 checksum, app bundle path

## Updating a Cask

1. Upload new release binary to the tool's GitHub releases
2. Update the cask `.rb` file: version, URL, sha256
3. Test locally: `brew style Casks/tool-name.rb`, then audit/fetch via the tapped cask
   (`brew audit --cask --online bardsec/tap/<token>`, `brew fetch --cask bardsec/tap/<token>`).
   Ignore the "not notable enough" audit item; it only applies to homebrew/cask.
4. Push — users get the update on next `brew update`
