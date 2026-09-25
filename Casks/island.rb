cask "island" do
  version "1.0.0"
  sha256 "80085ec4d87fba2dac9339e16ad2c8197b940bab4222792e43b86e7acd2a46ec"

  url "https://github.com/Sullivansome/island-releases/releases/download/v#{version}/Island-#{version}-macos-arm64.dmg",
      verified: "github.com/Sullivansome/island-releases/"
  name "Island"
  desc "Desktop island for agent activity, music, and plugins"
  homepage "https://island.brighteng.org/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Island.app"
  binary "#{appdir}/Island.app/Contents/MacOS/island-cli"

  uninstall quit: "dev.sullivansome.island"

  caveats <<~EOS
    Island requires a separately purchased Island 1.x license; there is no free trial.
    Check purchase availability at https://island.brighteng.org/pricing/ before installing.
    Before uninstalling, run the Agent Pulse setup --remove command documented on its site.
    Your plugins and settings are preserved when uninstalling.
  EOS
end
