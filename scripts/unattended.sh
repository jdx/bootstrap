#!/bin/bash
# Automatic login for this account, and no screen lock. sysadminctl asks for the
# password itself ("-"), so it is never in a variable or on a command line.
set -euo pipefail

user="$(id -un)"

if [[ "$(fdesetup status)" != "FileVault is Off."* ]]; then
  echo "FileVault is on, so this Mac can't log in by itself. Turn it off in System Settings > Privacy & Security, wait until that is done, and run this again." >&2
  exit 1
fi

auto_login() {
  [ "$(defaults read /Library/Preferences/com.apple.loginwindow autoLoginUser 2>/dev/null)" = "$user" ] && [ -e /etc/kcpassword ]
}
lock_off() { [[ "$(sysadminctl -screenLock status 2>&1)" == *"screenLock is off"* ]]; }

if auto_login; then
  echo "automatic login is on"
else
  echo "Automatic login: enter the password of $user"
  sudo sysadminctl -autologin set -userName "$user" -password -
  auto_login || { echo "automatic login is still off" >&2; exit 1; }
fi

if lock_off; then
  echo "the screen lock is off"
else
  echo "Screen lock: enter the password of $user"
  sysadminctl -screenLock off -password -
  lock_off || { echo "the screen lock is still on" >&2; exit 1; }
fi
