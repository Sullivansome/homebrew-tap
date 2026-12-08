cask "kterminal" do
  version "0.1.3"
  sha256 "34500065f8d8737fbff700759fca0f905d37a3eb568cbfc0224494b91000b9f3"

  url "https://github.com/Sullivansome/KTerminal-releases/releases/download/v#{version}/KTerminal-#{version}-macos-arm64.zip"
  name "KTerminal"
  desc "Native terminal and project workbench"
  homepage "https://github.com/Sullivansome/KTerminal-releases"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "KTerminal.app"
end
