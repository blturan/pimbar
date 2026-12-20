# Homebrew cask for pimbar. This repository doubles as its own tap:
#
#   brew tap blturan/pimbar https://github.com/blturan/pimbar
#   brew install --cask pimbar
#
# version and sha256 are kept current by the release workflow, when a release
# is published (.github/workflows/release.yml).
cask "pimbar" do
  version "0.6.1"
  sha256 "d3b6ffa15471ced0754ddd9ba41e5bb808c69c48f282d9cc9583088b2604e722"

  url "https://github.com/blturan/pimbar/releases/download/v#{version}/pimbar_#{version}_aarch64.dmg"
  name "pimbar"
  desc "Menu bar app for Azure PIM role activation and approvals"
  homepage "https://github.com/blturan/pimbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # Opening at login uses SMAppService, new in macOS 13.
  depends_on macos: :ventura
  # pimbar signs in to Azure with the Azure CLI's token.
  depends_on cask: "azure-cli"

  app "pimbar.app"

  uninstall quit: "dev.pimbar.desktop"

  zap trash: "~/Library/Application Support/dev.pimbar.desktop"
end
