# Homebrew tap for ScreenForge

On the Mac you want to control:

```bash
brew tap tunnaduong/screenforge
brew install --cask screenforge-agent
open -a "ScreenForge Agent"   # start now; afterwards it starts at every login
```

The agent runs in the background and starts at every login. Allow Screen Recording and
Accessibility for "ScreenForge Agent" when macOS asks. When a new device connects, a dialog
asks you to compare the 6-digit code and allow it.

The macOS client app:

```bash
brew install --cask screenforge
```

Neither app is notarized; the casks remove the quarantine attribute after install so they can open.
