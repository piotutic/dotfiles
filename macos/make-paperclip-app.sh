#!/bin/zsh
# Builds ~/Applications/Paperclip.app from paperclip-launcher.sh. Safe to re-run.
set -e
HERE="${0:A:h}"
APP="$HOME/Applications/Paperclip.app"

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$HERE/paperclip-launcher.sh" "$APP/Contents/MacOS/Paperclip"
chmod +x "$APP/Contents/MacOS/Paperclip"
[[ -f "$HERE/Paperclip.icns" ]] && cp "$HERE/Paperclip.icns" "$APP/Contents/Resources/Paperclip.icns"

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Paperclip</string>
  <key>CFBundleDisplayName</key><string>Paperclip</string>
  <key>CFBundleIdentifier</key><string>local.dotfiles.paperclip</string>
  <key>CFBundleExecutable</key><string>Paperclip</string>
  <key>CFBundleIconFile</key><string>Paperclip</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleVersion</key><string>1</string>
</dict>
</plist>
PLIST

touch "$APP"
echo "Built $APP"
