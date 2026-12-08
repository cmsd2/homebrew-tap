cask "aximar" do
  arch arm: "aarch64", intel: "x64"

  version "0.17.0"
  sha256 arm:   "797f2d838b00c0f55def8218e131cdde740dd7f70ce39f61b1d54c2db97fc0a4",
         intel: "dfc25ceeb26d6ff6b77cbed2688277c587aab8fe9a35e90d3fe22bf65c41072e"

  url "https://github.com/cmsd2/aximar/releases/download/v#{version}/Aximar_#{version}_#{arch}.dmg"
  name "Aximar"
  desc "Desktop GUI for the Maxima computer algebra system"
  homepage "https://github.com/cmsd2/aximar"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  # Language server, debug adapter and MCP server, released separately.
  depends_on formula: "cmsd2/tap/aximar-tools"

  app "Aximar.app"

  zap trash: [
    "~/Library/Application Support/com.aximar.app",
    "~/Library/Caches/com.aximar.app",
    "~/Library/Preferences/com.aximar.app.plist",
    "~/Library/Saved Application State/com.aximar.app.savedState",
    "~/Library/WebKit/com.aximar.app",
  ]
end
