cask "firewall-analyzer" do
  version "1.0.0"
  sha256 "3441023983cdad003406bae8844dece657397e95ecd6b56026c698a5876deb60"

  url "https://github.com/BardSec/firewall-analyzer/releases/download/v#{version}/Firewall-Analyzer-macOS.dmg"
  name "Firewall Analyzer"
  desc "Offline firewall config analyzer — visualize rule conflicts, shadowing, and overly permissive rules"
  homepage "https://github.com/BardSec/firewall-analyzer"

  depends_on macos: :monterey

  app "Firewall Analyzer.app"
end
