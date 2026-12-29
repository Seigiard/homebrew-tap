# Seigiard Homebrew tap

Install [Keylet](https://github.com/Seigiard/Keylet) on macOS 13 or later.

```sh
brew tap seigiard/tap
brew trust --cask seigiard/tap/keylet
brew install --cask seigiard/tap/keylet
open /Applications/Keylet.app
```

On older versions of Homebrew without the trust command, skip that step.
Quit Keylet before updating it.

```sh
brew update
brew upgrade --cask seigiard/tap/keylet
```

Use `brew uninstall --cask keylet` to remove the app and keep your settings.

## Update the cask

After publishing a release, run `./update-keylet 0.1.0` with the new version.
The script downloads the release and checks the published digest before updating the cask.
Review the diff, run `brew style Casks/keylet.rb`, then commit and push.
