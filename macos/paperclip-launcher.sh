#!/bin/zsh
# Opens the Paperclip dashboard, starting the local server first if it isn't running.
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
URL="http://127.0.0.1:3100"
LOG="$HOME/.paperclip/launcher.log"

up() { curl -fs -m 2 "$URL/api/health" >/dev/null; }

if ! up; then
  if ! command -v paperclipai >/dev/null; then
    osascript -e 'display alert "Paperclip is not installed" message "Run: npx paperclipai install"'
    exit 1
  fi
  # Runs under launchd, so the server outlives this launcher. Registered on demand only (no start at login).
  paperclipai service install --no-start-now --no-start-on-login >/dev/null 2>&1
  paperclipai service start >>"$LOG" 2>&1
  launchctl disable "gui/$(id -u)/ing.paperclip.paperclipai"   # 'start' re-enables login start; keep it on demand
  for i in {1..90}; do up && break; sleep 1; done
  if ! up; then
    osascript -e "display alert \"Paperclip didn't start\" message \"Check: paperclipai service logs\""
    exit 1
  fi
fi

if [[ -d "/Applications/Google Chrome.app" ]]; then
  open -na "Google Chrome" --args --app="$URL"   # its own window, no tabs or address bar
else
  open "$URL"
fi
