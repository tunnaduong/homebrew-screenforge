cask "screenforge-agent" do
  version "0.1.1"
  sha256 "6eb3b8bb17c4b025a015a07ed452f27826f82cdb4a9f00e6ca748c5eee89065a"

  url "https://github.com/tunnaduong/screenforge/releases/download/agent-v#{version}/ScreenForge-Agent-#{version}.zip"
  name "ScreenForge Agent"
  desc "Background agent that lets your ScreenForge devices control this computer"
  homepage "https://github.com/tunnaduong/screenforge"

  depends_on macos: :sonoma

  app "ScreenForge Agent.app"

  # Ad-hoc signed and not notarized: clear quarantine, then register the per-user LaunchAgent
  # (runs at login, restarted if it stops; pairing requests appear as a dialog). Homebrew's install
  # sandbox does not allow starting it, so opening the app once starts it right away.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ScreenForge Agent.app"]
    mkdir_p "Library/LaunchAgents", base: :home
    mkdir_p "Library/Logs/ScreenForge", base: :home
    run "ScreenForge Agent.app/Contents/MacOS/screenforge-agent",
        base:           :appdir,
        args:           ["--install-service"],
        writable_paths: ["Library/LaunchAgents", "Library/Logs/ScreenForge"],
        writable_base:  :home
  end

  uninstall launchctl: "dev.screenforge.agent",
            delete:    "~/Library/LaunchAgents/dev.screenforge.agent.plist"

  zap trash: [
    "~/Library/Application Support/ScreenForge/Agent",
    "~/Library/Logs/ScreenForge",
  ]

  caveats <<~EOS
    ScreenForge Agent runs in the background and starts at every login. Start it now with:
      open -a "ScreenForge Agent"
    The first time, macOS asks for Screen Recording and Accessibility for "ScreenForge Agent":
    allow both in System Settings → Privacy & Security.
    When a new device connects, a dialog asks you to compare the 6-digit code and allow it.
  EOS
end
