#!/bin/zsh
# Sets up a Mac from this repo. Safe to re-run.
set -e
DOTFILES="${0:A:h}"

# Link a file from this repo into place. An existing real file is kept as <name>.backup.
link() {
  local src="$DOTFILES/$1" dst="$2"
  mkdir -p "${dst:h}"
  if [[ -e "$dst" && ! -L "$dst" ]]; then mv "$dst" "$dst.backup"; fi
  ln -sfn "$src" "$dst"
}

# 1. Homebrew
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
grep -q 'brew shellenv' ~/.zprofile 2>/dev/null || echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile

# 2. Settings
link zsh/zshrc ~/.zshrc
link config/herdr/config.toml ~/.config/herdr/config.toml
export PATH="$HOME/.local/bin:$PATH"

# 3. Everything in the Brewfile (apps, CLI tools, AI agents, uv tools)
brew bundle --file "$DOTFILES/Brewfile" || echo "Some Brewfile items failed (see above). Continuing."

# 4. Self-updating tools, kept out of brew on purpose
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
command -v paperclipai >/dev/null || npx -y paperclipai@latest install

# 5. Paperclip.app in ~/Applications (opens the dashboard, starting the server if needed)
zsh "$DOTFILES/macos/make-paperclip-app.sh"

echo "Done. Open a new terminal tab."
echo "First time only: run 'paperclipai onboard' to set up Paperclip."
