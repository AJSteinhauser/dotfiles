#!/bin/bash
# Creates the machine-local ~/.gitconfig: identity + include of the shared dotfiles config.
# Anything written with `git config --global` (or by `gh auth setup-git`) lands here,
# not in the dotfiles repo.
set -e

SHARED="$HOME/.dotfiles/.gitconfig"
LOCAL="$HOME/.gitconfig"

# Older setups symlinked ~/.gitconfig to the dotfiles; replace that with a real file
if [ -L "$LOCAL" ]; then
  echo "🛠️ replacing symlinked $LOCAL with a machine-local file"
  rm "$LOCAL"
fi
touch "$LOCAL"

if ! git config --file "$LOCAL" --get-all include.path | grep -qxF "$SHARED"; then
  git config --file "$LOCAL" --add include.path "$SHARED"
fi

current_name=$(git config --file "$LOCAL" user.name || true)
current_email=$(git config --file "$LOCAL" user.email || true)

read -r -p "Git name for this machine [${current_name}]: " name
read -r -p "Git email for this machine [${current_email}]: " email
name=${name:-$current_name}
email=${email:-$current_email}

[ -n "$name" ] && git config --file "$LOCAL" user.name "$name"
[ -n "$email" ] && git config --file "$LOCAL" user.email "$email"
echo "✅ git identity: $(git config --file "$LOCAL" user.name) <$(git config --file "$LOCAL" user.email)>"

if command -v gh >/dev/null 2>&1; then
  if ! gh auth status >/dev/null 2>&1; then
    read -r -p "Log in to GitHub with gh now? [Y/n]: " answer
    if [[ ! "$answer" =~ ^[Nn] ]]; then
      gh auth login
    fi
  fi
  if gh auth status >/dev/null 2>&1; then
    gh auth setup-git
    echo "✅ git uses gh for GitHub credentials"
  fi
fi
