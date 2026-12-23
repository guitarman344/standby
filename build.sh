#!/bin/zsh
# Compila Standby, assembla il bundle .app, lo firma ad-hoc e lo installa in ~/Applications.
set -euo pipefail
cd "$(dirname "$0")"
swift build -c release
APP="build/Standby.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp .build/release/Standby "$APP/Contents/MacOS/Standby"
cp Info.plist "$APP/Contents/Info.plist"
codesign --force --sign - "$APP"
if [[ "${1:-}" == "--install" ]]; then
  pkill -x Standby 2>/dev/null || true
  rm -rf "$HOME/Applications/Standby.app"
  cp -R "$APP" "$HOME/Applications/"
  open "$HOME/Applications/Standby.app"
  echo "Installata / Installed: ~/Applications/Standby.app"
fi
