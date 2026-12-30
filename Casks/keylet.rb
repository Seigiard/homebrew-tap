cask "keylet" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.6"
  sha256 arm:   "19dddf95f9805651463f2a20c59d7d7025b2659f62959024d923fce504bf850f",
         intel: "dca5fa693e830edaf5bc6d277a331e11716ed9723eeae1b7abf72b19ef957c80"

  url "https://github.com/Seigiard/Keylet/releases/download/v#{version}/Keylet-#{arch}.zip"
  name "Keylet"
  desc "Menu bar utility for keyboard layouts and Hyper key navigation"
  homepage "https://github.com/Seigiard/Keylet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Keylet.app"

  uninstall quit: "dev.seigiard.Keylet"

  zap trash: "~/Library/Preferences/dev.seigiard.Keylet.plist"

  caveats <<~EOS
    Keylet uses a self-signed certificate and has not been notarized by Apple.
    Review the setup instructions at https://github.com/Seigiard/Keylet before enabling keyboard access.
  EOS
end
