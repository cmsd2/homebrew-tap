cask "aximar" do
  arch arm: "aarch64", intel: "x64"

  version "0.16.0"
  sha256 arm:   "216cb1eb1ed5f71f56ce5826d4f81ab075e34cb1c53a7c3a922031edfbafc317",
         intel: "386ea270ffef14f35b760f8c1b86523b581d614daf84ff2c201c1087dcb7e4f8"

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
