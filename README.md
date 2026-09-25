# Island Homebrew tap

Installation recipe for the official Island macOS application. The app is proprietary; plugins and SDK are MIT open source.

After the public release and this tap are published:

```sh
brew install --cask Sullivansome/tap/island
```

The cask must refer to a public, versioned, Developer ID signed and notarized DMG in `Sullivansome/island-releases`. It installs `Island.app` and links `island-cli`. Only architectures present in the cask are supported by that release. A paid license is purchased separately from the Island website.

## Maintenance

Generate `Casks/island.rb` using the private core repository's `scripts/prepare-homebrew.py`. The generator verifies the DMG, its embedded app, signatures, notarization staples, architecture, bundle version and minimum macOS version before calculating its SHA-256. Never substitute `sha256 :no_check` or remove quarantine to make a failing package install.

Upload the exact verified binary first. Confirm an anonymous download matches the cask hash, then commit and push the cask. Publish no core source in this repository. Do not advance automatically to a new paid major version: publish a versioned cask for that major and let customers opt in.

Uninstall preserves user settings and plugins. Remove Agent Pulse hooks with the plugin's documented `setup --remove` command before uninstalling Island. Hook removal is not an automatic cask action because it modifies other applications' configuration.

[Website and purchase terms](https://island.brighteng.org/terms/)
