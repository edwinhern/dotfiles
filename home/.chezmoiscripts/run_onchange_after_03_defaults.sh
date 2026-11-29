#!/usr/bin/env bash
# @file run_onchange_after_03_defaults.sh
# @brief Apply macOS Finder, Dock, screenshot, and browser defaults.
set -euo pipefail

# chezmoi keeps the caller's PATH, which lacks Homebrew on a fresh Mac.
export PATH="/opt/homebrew/bin:$PATH"
# Best-effort commands below end in `|| true` because they exit non-zero when
# the target app is not running or not installed.
osascript -e 'tell application "System Settings" to quit' || true

defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false
defaults write com.apple.finder ShowSidebar -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowTabView -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder CreateDesktop -bool false
killall Finder || true

defaults write com.apple.dock orientation -string bottom
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock tilesize -int 42
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-time-modifier -float 0.5
defaults write com.apple.dock autohide-delay -float 0
# Recent apps get their own section between two divider lines.
defaults write com.apple.dock show-recents -bool true

if command -v dockutil >/dev/null 2>&1; then
  dockutil --no-restart --remove all >/dev/null 2>&1 || true
  for app in \
    "/System/Applications/Apps.app" \
    "/System/Applications/System Settings.app" \
    "/System/Applications/Utilities/Activity Monitor.app" \
    "/Applications/Google Chrome.app" \
    "/Applications/Visual Studio Code.app" \
    "/Applications/Ghostty.app" \
    "/Applications/Claude.app" \
    "/Applications/Notion.app" \
    "/Applications/Discord.app" \
    "/System/Applications/Notes.app" \
    "${HOME}/Applications/Chrome Apps.localized/YouTube Music.app"; do
    [ -d "${app}" ] && dockutil --no-restart --add "${app}" >/dev/null
  done
else
  echo "warn: dockutil not found. Run 'brew install dockutil' and rerun 'chezmoi apply'." >&2
fi
killall Dock || true

defaults write com.apple.screencapture disable-shadow -bool true
mkdir -p "${HOME}/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "${HOME}/Pictures/Screenshots"
defaults write com.apple.screencapture show-thumbnail -bool false
killall SystemUIServer || true

defaults write com.apple.CrashReporter DialogType none
defaults write com.apple.LaunchServices LSQuarantine -bool false
defaults write -g AppleShowScrollBars -string Always

if ! defaults read com.apple.LaunchServices/com.apple.launchservices.secure 2>/dev/null |
  grep -q '"LSHandlerRoleAll" = "com\.google\.chrome"'; then
  open -a "Google Chrome" --args --make-default-browser || true
fi
