#!/usr/bin/env zsh

# =============================================================================
# macos-settings.zsh
# macOS 26 (Tahoe) and newer — personal system preferences setup
#
# Usage:
#   chmod +x macos-settings.zsh
#   ./macos-settings.zsh
#
# What this script does:
#   - Disables click-on-desktop hiding windows (macOS 14+)
#   - Shows all file extensions in Finder
#   - Auto-empties Trash after 30 days
#   - Reduces transparency system-wide
#   - Increases contrast (darkens borders, forces opaque menu bar)
#   - Sets cursor size to 4x normal
#   - Opens the one setting that can't yet be scripted (Menu Bar Background)
#
# Restart note:
#   Transparency and contrast changes require a logout or restart to fully apply.
#   Cursor size writes the value correctly but may also need a logout to render.
# =============================================================================

# --- Safety check: macOS 26 or newer required -------------------------------

os_major=$(sw_vers -productVersion | cut -d. -f1)

if (( os_major < 26 )); then
  echo "⚠️  Warning: This script targets macOS 26 (Tahoe) and newer."
  echo "   You are running macOS ${os_major}. Some settings may not apply."
  echo "   Continuing anyway in 3 seconds... (Ctrl-C to abort)"
  sleep 3
fi

echo ""
echo "🔧 Applying macOS settings..."
echo ""

# =============================================================================
# SECTION 1 — FINDER
# =============================================================================

echo "📁 Finder settings..."

# Disable "click wallpaper to hide windows" (introduced macOS Sonoma / 14)
# Sets "Click wallpaper to reveal desktop" to "Only in Stage Manager"
# which effectively disables it when Stage Manager is off (the default).
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
echo "   ✓ Disabled click-desktop-to-hide-windows"

# Show all file extensions (e.g. photo.jpg, document.pdf)
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
echo "   ✓ Show all file extensions"

# Auto-empty Trash after 30 days
defaults write com.apple.finder FXRemoveOldTrashItems -bool true
echo "   ✓ Auto-empty Trash after 30 days"

# =============================================================================
# SECTION 2 — APPEARANCE & ACCESSIBILITY
# =============================================================================

echo ""
echo "🎨 Appearance & Accessibility settings..."

# Reduce transparency system-wide — makes menu bar, Dock, sidebars, and
# windows use solid backgrounds instead of blurring whatever is behind them.
# In macOS 26 Light Mode this produces a solid gray menu bar.
# ⚠️  Requires logout/restart to fully take effect.
defaults write com.apple.universalaccess reduceTransparency -bool true
echo "   ✓ Reduce transparency (requires logout to fully apply)"

# Increase contrast — darkens borders around buttons, windows, and controls.
# Also forces reduceTransparency on. Together these give the most solid,
# classic-looking menu bar achievable in macOS 26 Light Mode.
# ⚠️  Requires logout/restart to fully take effect.
defaults write com.apple.universalaccess increaseContrast -bool true
echo "   ✓ Increase contrast (requires logout to fully apply)"

# Cursor size — scale 1.0 = normal, 4.0 = maximum (~4x normal size).
# The value is written correctly here. If the cursor doesn't change size
# immediately, log out and back in and it will take effect on next login.
defaults write com.apple.universalaccess mouseDriverCursorSize -float 4.0
echo "   ✓ Cursor size set to 4x"

# =============================================================================
# SECTION 3 — MENU BAR BACKGROUND (manual step required)
# =============================================================================
#
# "Show Menu Bar Background" is a new macOS 26 toggle in System Settings →
# Menu Bar. The underlying defaults key for this setting is not yet publicly
# confirmed, so we can't script it safely without risking it silently doing
# nothing (or worse, writing to the wrong domain).
#
# Enabling it gives you a solid bar background instead of floating items.
# Combined with reduceTransparency above, this is the most opaque, classic-
# looking Light Mode menu bar achievable in macOS 26.
#
# The line below opens System Settings directly to the Menu Bar page so you
# only need to flip one toggle.

echo ""
echo "📋 One manual step required for the menu bar background..."
echo "   Opening System Settings → Menu Bar now."
echo "   👉 Turn ON 'Show Menu Bar Background'"
sleep 2
open "x-apple.systempreferences:com.apple.ControlCenter-Settings.extension?MenuBar"

# =============================================================================
# SECTION 4 — APPLY CHANGES
# =============================================================================

echo ""
echo "♻️  Restarting affected system processes..."

# Restart Finder to apply extension and Trash settings
killall Finder 2>/dev/null && echo "   ✓ Finder restarted"

# Restart SystemUIServer to refresh the menu bar
killall SystemUIServer 2>/dev/null && echo "   ✓ SystemUIServer restarted"

# =============================================================================
# DONE
# =============================================================================

echo ""
echo "✅ Done! Summary of what was set:"
echo ""
echo "   Finder"
echo "   • Click desktop no longer hides windows"
echo "   • All file extensions are shown"
echo "   • Trash auto-empties after 30 days"
echo ""
echo "   Appearance & Accessibility"
echo "   • Transparency reduced system-wide"
echo "   • Contrast increased"
echo "   • Cursor size set to 4x normal"
echo ""
echo "   ⚠️  IMPORTANT: Log out and back in (or restart) for transparency"
echo "   and contrast changes to fully take effect."
echo ""
echo "   📋 Don't forget the one manual step:"
echo "   System Settings → Menu Bar → turn on 'Show Menu Bar Background'"
echo ""
