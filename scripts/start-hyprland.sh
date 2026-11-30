#!/bin/sh
# Start Hyprland from the tty (see docs/polkit.md).
#
# FreeBSD caps Unix socket paths at 104 bytes. Hyprland's event socket is
# $XDG_RUNTIME_DIR/hypr/<61-char signature>/.socket2.sock, which doesn't fit
# under /var/run/xdg/<username>, so use a shorter runtime dir. Set after
# ck-launch-session, which overwrites XDG_RUNTIME_DIR with that long one.
set -eu

rt=/tmp/xdg-$(id -u)
mkdir -m 700 "$rt" 2>/dev/null || true
# /tmp is shared: refuse a symlink or a dir someone else created.
if [ -L "$rt" ] || [ ! -d "$rt" ] || [ ! -O "$rt" ]; then
	echo "$rt is not a directory owned by $(id -un)" >&2
	exit 1
fi
chmod 700 "$rt"

exec ck-launch-session env XDG_RUNTIME_DIR="$rt" dbus-run-session start-hyprland
