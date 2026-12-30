cask "keylet" do
  version "0.1.2"
  sha256 "02006417cce64f35f249253e8e3aa7c0b6c41c3baf1d0132882e5d65f63ee2e7"

  url "https://github.com/Seigiard/Keylet/releases/download/v#{version}/Keylet.zip"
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
