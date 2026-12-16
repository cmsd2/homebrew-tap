cask "aximar" do
  arch arm: "aarch64", intel: "x64"

  version "0.18.0"
  sha256 arm:   "35b4039b33ef0964626c42abfca50fa037530d55b993e9df65aa3102a0bb1287",
         intel: "6d653ff0c639c984810c9bc594cd57bef3a6dbaf47115b6d2b2268ed33589102"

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
