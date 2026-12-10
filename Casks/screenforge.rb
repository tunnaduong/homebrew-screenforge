cask "screenforge" do
  version "0.1.0"
  sha256 "4d6dfede2c6ac0f7bd53a172ffdc49809c65cd0730e67859e5b94b4728004501"

  url "https://github.com/tunnaduong/homebrew-screenforge/releases/download/v#{version}/ScreenForge-#{version}-macos.zip"
  name "ScreenForge"
  desc "Remote desktop client for ScreenForge agents and VNC servers"
  homepage "https://github.com/tunnaduong/homebrew-screenforge"

  depends_on macos: ">= :sonoma"

  app "ScreenForge.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper would block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ScreenForge.app"]
  end

  zap trash: [
    "~/Library/Preferences/dev.screenforge.mac.plist",
    "~/Library/Saved Application State/dev.screenforge.mac.savedState",
  ]
end
