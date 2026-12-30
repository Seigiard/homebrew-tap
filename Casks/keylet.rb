cask "keylet" do
  version "0.1.3"
  sha256 "c999b76cda18a0dab4ca17bd713dbe7e63e250094d86d866e9931c7ca0fef638"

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
