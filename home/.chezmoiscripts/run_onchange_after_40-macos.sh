#!/bin/bash
# Only preferences that are actually in use. The old 2018 script is in .macos.
set -euo pipefail

# Keyboard, mouse, appearance
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"

# Tap to click (built-in and Magic Trackpad)
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# Finder: list view, new windows open the Desktop
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
defaults write com.apple.finder NewWindowTarget -string "PfDe"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/Desktop/"

# Dock
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock tilesize -int 45
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock mru-spaces -bool false

killall Finder Dock 2>/dev/null || true
echo "macOS preferences applied. Log out and back in for keyboard and trackpad changes."
