cask "keylet" do
  version "0.1.1"
  sha256 "56b13cfb2ed6fe2730209cec8b5dd0683a95d44a554e01626f813ac2051b23fd"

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
    Keylet is ad hoc signed and has not been notarized by Apple.
    Review the setup instructions at https://github.com/Seigiard/Keylet before enabling keyboard access.
  EOS
end
