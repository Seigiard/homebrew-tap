cask "keylet" do
  version "0.1.0"
  sha256 "b0ba8e553ac80cb70393f0c2d360ef1bd9682f9a2ec2e5a84483f282399cd257"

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
