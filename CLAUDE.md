# Homebrew Tap

Homebrew formulae repository for BardSec security tools (PCAP Detective, Firewall Analyzer).

## Structure

```
Casks/
  pcap-detective.rb       # PCAP Detective cask definition
  firewall-analyzer.rb    # Firewall Analyzer cask definition
```

## How It Works

- This repo acts as a Homebrew tap source
- Cask definitions reference binary releases from GitHub
- Users install via: `brew tap bardsec/tap && brew install --cask <tool>`
- Each cask specifies: download URL, SHA256 checksum, app bundle path

## Updating a Cask

1. Upload new release binary to the tool's GitHub releases
2. Update the cask `.rb` file: version, URL, sha256
3. Test locally: `brew install --cask Casks/tool-name.rb`
4. Push — users get the update on next `brew update`
