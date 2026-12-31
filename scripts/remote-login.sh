#!/bin/bash
# Turns on Remote Login. `systemsetup -setremotelogin on` needs Full Disk Access
# for the terminal; loading the service with launchctl doesn't.
set -euo pipefail

on() { sudo launchctl print system/com.openssh.sshd >/dev/null 2>&1; }

if on; then
  echo "Remote Login is on"
  exit 0
fi
# A new Mac has no host keys until the first login, and sshd can't check its
# settings without them.
sudo ssh-keygen -A >/dev/null
# Never start it with password login still allowed.
# Older versions of sshd print the names in lower case.
settings="$(sudo /usr/sbin/sshd -T | tr '[:upper:]' '[:lower:]')"
if [[ $'\n'"$settings"$'\n' != *$'\npasswordauthentication no\n'* ]]; then
  echo "sshd would accept passwords; not turning on Remote Login" >&2
  exit 1
fi
sudo launchctl enable system/com.openssh.sshd
sudo launchctl bootstrap system /System/Library/LaunchDaemons/ssh.plist
on || { echo "Remote Login did not start; turn it on in System Settings > General > Sharing" >&2; exit 1; }
echo "turned on Remote Login"
