# dotfiles

## New Mac

1. Sign in to the App Store app.
2. In Terminal (accept the developer tools prompt if it appears, then re-run):
   ```bash
   git clone https://github.com/piotutic/dotfiles ~/dotfiles && zsh ~/dotfiles/setup.sh
   ```
3. Set up Paperclip once: `paperclipai onboard` (pick Quickstart).

## What's where

| Path | What it holds |
|---|---|
| `Brewfile` | Apps, command-line tools, AI coding agents and `uv` Python tools |
| `setup.sh` | Installs everything, links the settings below, installs Claude Code and Paperclip |
| `zsh/zshrc` | Linked to `~/.zshrc` (PATH, `HF_HOME` for model weights) |
| `config/herdr/config.toml` | Linked to `~/.config/herdr/config.toml` |
| `macos/` | Builds `~/Applications/Paperclip.app` (launcher script + icon) |

Settings are symlinks, so editing `~/.zshrc` edits the copy in this repo. Commit it afterwards.

## Paperclip

Open **Paperclip** from Spotlight, Launchpad or the Dock (drag it there from `~/Applications`
on a new Mac). It starts the local server if needed and opens the dashboard in its own
Chrome window. The server runs as an on-demand background service: it does not start at login.

```bash
paperclipai service stop      # stop the server when you're done
paperclipai service status    # is it running?
paperclipai service logs      # if something looks wrong
```

Changed the launcher? Rebuild the app: `zsh ~/dotfiles/macos/make-paperclip-app.sh`.

Not tracked on purpose: `~/.gitconfig` (this repo is public), `~/.config/gh` (sign-in),
`~/.paperclip` (Paperclip's database and secrets), model weights in `~/Models`.

## Notes

- `mas` can only re-download apps your Apple Account already owns.
  If one fails, click Get once in the App Store, then re-run setup.
- The `uv` tools run on Python 3.12. If one fails to install on a newer default,
  install it by hand: `uv tool install --python 3.12 mflux`.

## Day to day

```bash
brew update && brew upgrade               # apps, CLI tools, Codex, OpenCode, pi
uv tool upgrade --all                     # hf, mflux, modal
paperclipai update                        # Paperclip (backs up its database first)
brew bundle check --file ~/dotfiles/Brewfile     # anything missing?
brew bundle cleanup --file ~/dotfiles/Brewfile   # anything extra? (--force removes)
```

Installed something new? Add its line to the `Brewfile` by hand so the grouping and comments stay.
To see the exact line: `brew bundle dump --file=- --uv | grep <name>`.
