#!/bin/bash

./install-helpers-scripts/shared/rename-root.sh

if command -v brew >/dev/null 2>&1; then
  echo "✅ Homebrew is installed."
else
  echo "❌ Homebrew is not installed."
  echo "🛠️ Installing homebrew now..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo >> "$HOME/.zprofile"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if command -v bat >/dev/null 2>&1; then
  echo "✅ bat is installed."
else
  echo "❌ bat is not installed."
  echo "🛠️ Installing bat now..."
  brew install bat
fi

if command -v tms >/dev/null 2>&1; then
  echo "✅ tmux-sessionizer is installed."
else
  echo "❌ tmux-sessionizer is not installed."
  echo "🛠️ Installing tms now..."
  brew install tmux-sessionizer
fi

if command -v gh >/dev/null 2>&1; then
  echo "✅ gh is installed."
else
  echo "❌ gh is not installed."
  echo "🛠️ Installing gh now..."
  brew install gh
fi

if command -v delta >/dev/null 2>&1; then
  echo "✅ delta is installed."
else
  echo "❌ delta is not installed."
  echo "🛠️ Installing delta now..."
  brew install git-delta
fi

if command -v rg >/dev/null 2>&1; then
  echo "✅ ripgrep is installed."
else
  echo "❌ ripgrep is not installed."
  echo "🛠️ Installing ripgrep now..."
  brew install ripgrep
fi

if command -v cloc >/dev/null 2>&1; then
  echo "✅ cloc is installed."
else
  echo "❌ cloc is not installed."
  echo "🛠️ Installing cloc now..."
  brew install cloc
fi

if command -v htop >/dev/null 2>&1; then
  echo "✅ htop is installed."
else
  echo "❌ htop is not installed."
  echo "🛠️ Installing htop now..."
  brew install htop
fi

if command -v tmux >/dev/null 2>&1; then
  echo "✅ tmux is installed."
else
  echo "❌ tmux is not installed."
  echo "🛠️ Installing tmux now..."
  brew install tmux
fi


if command -v nvim >/dev/null 2>&1; then
  echo "✅ neovim is installed."
else
  echo "❌ neovim is not installed."
  echo "🛠️ Installing neovim now..."
  brew install neovim
fi

if command -v tree-sitter >/dev/null 2>&1; then
  echo "✅ tree-sitter CLI is installed."
else
  echo "❌ tree-sitter CLI is not installed."
  echo "🛠️ Installing tree-sitter CLI now (nvim-treesitter needs it to build parsers)..."
  brew install tree-sitter-cli
fi

if test -d "$HOME/.config"; then 
  echo "✅ config folder exists"
else
  echo "❌ config folder does not exists"
  echo "🛠️ creating config folder"
  mkdir "$HOME/.config"
fi

if test -d "/Applications/Ghostty.app"; then
  echo "✅ ghostty is installed."
else
  echo "❌ ghostty is not installed."
  echo "🛠️ Installing ghostty now..."
  brew install --cask ghostty
fi

if test -d "/Applications/Google Chrome.app"; then
  echo "✅ chrome is installed."
else
  echo "❌ chrome is not installed."
  echo "🛠️ Installing chrome now..."
  brew install --cask google-chrome
fi

# Uses macOS's own NSWorkspace API via JavaScript for Automation (no extra tools)
current_browser=$(osascript -l JavaScript -e 'ObjC.import("AppKit"); $.NSWorkspace.sharedWorkspace.URLForApplicationToOpenURL($.NSURL.URLWithString("https://example.com")).path.js' 2>/dev/null)
if [ "$current_browser" = "/Applications/Google Chrome.app" ]; then
  echo "✅ chrome is the default browser."
else
  echo "🛠️ Setting chrome as the default browser (confirm in the macOS prompt)..."
  osascript -l JavaScript -e 'ObjC.import("AppKit")
    var ws = $.NSWorkspace.sharedWorkspace
    var app = $.NSURL.fileURLWithPath("/Applications/Google Chrome.app")
    ws.setDefaultApplicationAtURLToOpenURLsWithSchemeCompletionHandler(app, "http", null)
    ws.setDefaultApplicationAtURLToOpenURLsWithSchemeCompletionHandler(app, "https", null)
    delay(1)' >/dev/null
fi

if command -v lazygit >/dev/null 2>&1; then
  echo "✅ lazygit is installed."
else
  echo "❌ lazygit is not installed."
  echo "🛠️ Installing lazygit now..."
  brew install lazygit
fi

if test -d "/Applications/Rectangle.app"; then
  echo "✅ rectangle is installed."
else
  echo "❌ rectangle is not installed."
  echo "🛠️ Installing rectangle now..."
  brew install --cask rectangle
fi

if test -d "/Applications/Alfred 4.app"; then
  echo "✅ alfred 4 is installed."
else
  echo "❌ alfred 4 is not installed."
  echo "🛠️ Installing alfred 4 now..."
  brew install --cask alfred@4
fi

if command -v zsh >/dev/null 2>&1; then
  echo "✅ zsh is installed."
else
  echo "❌ zsh is not installed."
  echo "🛠️ Installing zsh now..."
  brew install zsh
fi


if command -v node >/dev/null 2>&1; then
  echo "✅ node is installed."
else
  echo "❌ node is not installed."
  echo "🛠️ Installing node now..."
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
  \. "$HOME/.nvm/nvm.sh"
  nvm install 22
  node -v 
  nvm current 
  npm -v 
fi

# https://github.com/romkatv/powerlevel10k
# download powerlevel10k config files
# check if powerline10k exists in ~/.configs/powerline10k

# Install oh-my-zsh first: its installer aborts if ~/.oh-my-zsh already exists
if test -f "$HOME/.oh-my-zsh/oh-my-zsh.sh"; then
  echo "✅ oh-my-zsh is installed."
else
  echo "🛠️ Installing oh-my-zsh now..."
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if test -d "$P10K_DIR"; then
  echo "✅ powerlevel10k is installed."
else
  echo "🛠️ Installing powerlevel10k now..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
fi

# Symlink $2 -> $1, backing up any real file already at $2
link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "📦 backing up $2 to $2.bak"
    mv "$2" "$2.bak"
  fi
  mkdir -p "$(dirname "$2")"
  ln -sfn "$1" "$2"
}

# Linkers
echo "🛠️ linking neovim config"
link "$HOME/.dotfiles/nvim" "$HOME/.config/nvim"

echo "🛠️ linking ghostty config"
link "$HOME/.dotfiles/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"

echo "🛠️ configuring git for this machine"
./install-helpers-scripts/shared/setup-git.sh

# ~/.zshrc is a machine-local file (installers append to it) that sources the
# shared, tracked config. Create it once; never overwrite it.
ZSH_SHARED_LINE='source "$HOME/.dotfiles/zsh/shared.zsh"'
if [ -L "$HOME/.zshrc" ] || [ ! -e "$HOME/.zshrc" ]; then
  echo "🛠️ creating machine-local ~/.zshrc"
  rm -f "$HOME/.zshrc"
  cp "$HOME/.dotfiles/zsh/zshrc.template" "$HOME/.zshrc"
elif ! grep -qxF "$ZSH_SHARED_LINE" "$HOME/.zshrc"; then
  echo "🛠️ adding shared zsh config to the top of existing ~/.zshrc (backup at ~/.zshrc.bak)"
  cp "$HOME/.zshrc" "$HOME/.zshrc.bak"
  { echo "$ZSH_SHARED_LINE"; echo; cat "$HOME/.zshrc.bak"; } > "$HOME/.zshrc"
else
  echo "✅ ~/.zshrc loads the shared zsh config"
fi

echo "🛠️ linking tmux config"
link "$HOME/.dotfiles/.tmux.conf" "$HOME/.tmux.conf"
link "$HOME/.dotfiles/.tmux" "$HOME/.tmux"

echo "🛠️ linking tms config"
link "$HOME/.dotfiles/tms/config.toml" "$HOME/Library/Application Support/tms/config.toml"


# macOS system settings
echo "🛠️ mapping caps lock to escape"
# Same as System Settings > Keyboard > Modifier Keys, for the built-in keyboard
defaults -currentHost write -g com.apple.keyboard.modifiermapping.0-0-0 -array \
  '<dict><key>HIDKeyboardModifierMappingSrc</key><integer>30064771129</integer><key>HIDKeyboardModifierMappingDst</key><integer>30064771113</integer></dict>'

echo "🛠️ disabling natural scrolling"
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
# Apply without logging out (falls back to taking effect at next login)
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

echo "🛠️ enabling dock auto-hide"
defaults write com.apple.dock autohide -bool true
killall Dock

echo "🛠️ speeding up key repeat (takes effect after logging out)"
# Fastest values reachable from System Settings > Keyboard are 2 and 15
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
# Hold a key to repeat it instead of showing the accent menu
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

echo "🛠️ showing battery percentage in the menu bar"
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true
killall ControlCenter 2>/dev/null || true

echo "🛠️ configuring finder"
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
# List view by default
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv
killall Finder

echo "🛠️ moving spotlight to option+space"
# 64 = Show Spotlight search; params are (char, keycode, modifiers): space, 49, option
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
  '<dict><key>enabled</key><true/><key>value</key><dict><key>type</key><string>standard</string><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>524288</integer></array></dict></dict>'
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

echo "🛠️ setting alfred hotkey to cmd+space"
# The hotkey lives in a per-Mac folder, preferences/local/<hash>. Alfred (4 and 5)
# names it sha1(serial number + a fixed "pepper" string from its framework), so we
# can write it before Alfred's first launch.
alfred_support="$HOME/Library/Application Support/Alfred"
alfred_serial=$(ioreg -rd1 -c IOPlatformExpertDevice | awk -F'"' '/IOPlatformSerialNumber/{print $4}')
alfred_hash=$(plutil -extract localhash raw "$alfred_support/prefs.json" 2>/dev/null)
if [ -z "$alfred_hash" ] && [ -n "$alfred_serial" ]; then
  alfred_hash=$(printf '%s' "$alfred_serial [pepper] fixed hash for non synced settings in synched Alfred Preferences" | shasum | cut -c1-40)
fi
# Follow a custom (synced) preferences folder if one is set
alfred_prefs_dir=$(plutil -extract current raw "$alfred_support/prefs.json" 2>/dev/null)
[ -n "$alfred_prefs_dir" ] || alfred_prefs_dir="$alfred_support/Alfred.alfredpreferences"
if [ -n "$alfred_hash" ]; then
  osascript -e 'quit app "Alfred 4"' 2>/dev/null || true
  hotkey_dir="$alfred_prefs_dir/preferences/local/$alfred_hash/hotkey"
  mkdir -p "$hotkey_dir"
  # key 49 = space, mod 1048576 = command
  cat > "$hotkey_dir/prefs.plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>default</key>
	<dict>
		<key>key</key>
		<integer>49</integer>
		<key>mod</key>
		<integer>1048576</integer>
		<key>string</key>
		<string> </string>
	</dict>
</dict>
</plist>
EOF
  open -a "Alfred 4"
else
  echo "⚠️ couldn't work out alfred's prefs folder; set the hotkey to cmd+space in Alfred Preferences"
fi

echo "🛠️ starting alfred and rectangle at login"
for app in "Alfred 4" "Rectangle"; do
  # Remove any stale entry first (e.g. one pointing at a deleted app), then re-add
  osascript -e "tell application \"System Events\" to delete (every login item whose name is \"$app\")" >/dev/null 2>&1 || true
  osascript -e "tell application \"System Events\" to make login item at end with properties {path:\"/Applications/$app.app\", hidden:true}" >/dev/null
done
open -a Rectangle

echo "🛠️ Getting latest tmux plugin manager"
rm -rf "$HOME/.tmux/plugins/tpm"
git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

# Old manual catppuccin install location; tpm now manages it in ~/.tmux/plugins
rm -rf "$HOME/.config/tmux/plugins/catppuccin"

echo "🛠️ Installing tmux plugins"
# install_plugins reads TMUX_PLUGIN_MANAGER_PATH from a running server, so keep
# one alive (a detached session loads ~/.tmux.conf, which runs tpm and sets it)
tmux new-session -d -s __tpm_install
"$HOME/.tmux/plugins/tpm/bin/install_plugins"
tmux kill-session -t __tpm_install 2>/dev/null || true
# If other sessions are running, reload so the new plugins apply right away
tmux source-file "$HOME/.tmux.conf" 2>/dev/null || true

exit
