# Island Homebrew tap

Installation recipe for the official Island macOS application. The app is proprietary; plugins and SDK are MIT open source.

**Current release: Island 1.0.0.** Plugin operation requires a valid Island 1.x license, available for US$19 once for two Macs. There is no free trial. [Buy a license](https://island.brighteng.org/pricing/) and activate it in Island → Settings → License.

Install:

```sh
brew install --cask Sullivansome/tap/island
```

If Homebrew requests trust for this vendor tap, review [the cask](https://github.com/Sullivansome/homebrew-tap/blob/main/Casks/island.rb), run `brew trust --cask Sullivansome/tap/island`, then repeat the installation. This trusts only the Island recipe, not every item in the tap.

The cask must refer to a public, versioned, Developer ID signed and notarized DMG in `Sullivansome/island-releases`. It installs `Island.app` and links `island-cli`. Only architectures present in the cask are supported by that release. A paid license is purchased separately from the Island website.

## Maintenance

Generate `Casks/island.rb` using the private core repository's `scripts/prepare-homebrew.py`. The generator verifies the DMG, its embedded app, signatures, notarization staples, architecture, bundle version and minimum macOS version before calculating its SHA-256. Never substitute `sha256 :no_check` or remove quarantine to make a failing package install.

Upload the exact verified binary first. Confirm an anonymous download matches the cask hash, then commit and push the cask. Publish no core source in this repository. Do not advance automatically to a new paid major version: publish a versioned cask for that major and let customers opt in.

Uninstall preserves user settings and plugins. Remove Agent Pulse hooks with the plugin's documented `setup --remove` command before uninstalling Island. Hook removal is not an automatic cask action because it modifies other applications' configuration.

[Website and purchase terms](https://island.brighteng.org/terms/)

Stable releases use the standard Homebrew audit checks, with no prerelease exception.
