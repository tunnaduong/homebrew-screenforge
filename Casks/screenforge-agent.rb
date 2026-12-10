cask "screenforge-agent" do
  version "0.1.0"
  sha256 "0d52f4b617b60b8e06d6afb0fe1adcc9f3cff61bbd5d7e691b6e866e9582ccec"

  url "https://github.com/tunnaduong/screenforge/releases/download/v#{version}/ScreenForge-Agent-#{version}.zip"
  name "ScreenForge Agent"
  desc "Background agent that lets your ScreenForge devices control this computer"
  homepage "https://github.com/tunnaduong/screenforge"

  depends_on macos: :sonoma

  app "ScreenForge Agent.app"

  # Ad-hoc signed and not notarized: clear quarantine, then start the agent as a per-user
  # LaunchAgent (runs at login, restarted if it stops; pairing requests appear as a dialog).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ScreenForge Agent.app"]
    mkdir_p "Library/LaunchAgents", base: :home
    mkdir_p "Library/Logs/ScreenForge", base: :home
    run "ScreenForge Agent.app/Contents/MacOS/screenforge-agent",
        base:           :appdir,
        args:           ["--install-service"],
        writable_paths: ["Library/LaunchAgents", "Library/Logs/ScreenForge"],
        writable_base:  :home
    # Opening the app starts the service outside Homebrew's sandbox, where launchctl is allowed.
    run "/usr/bin/open", args: ["-g", "-a", "{{appdir}}/ScreenForge Agent.app"], must_succeed: false
  end

  uninstall launchctl: "dev.screenforge.agent",
            delete:    "~/Library/LaunchAgents/dev.screenforge.agent.plist"

  zap trash: [
    "~/Library/Application Support/ScreenForge/Agent",
    "~/Library/Logs/ScreenForge",
  ]

  caveats <<~EOS
    ScreenForge Agent now runs in the background and starts at every login.
    The first time, macOS asks for Screen Recording and Accessibility for "ScreenForge Agent":
    allow both in System Settings → Privacy & Security.
    When a new device connects, a dialog asks you to compare the 6-digit code and allow it.
  EOS
end
