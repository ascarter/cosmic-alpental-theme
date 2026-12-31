#!/bin/bash
# Round-trip generated themes without connecting to the desktop session.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
unset DBUS_SESSION_BUS_ADDRESS DISPLAY WAYLAND_DISPLAY
export LANG=en_US.UTF-8 HOME=$tmp XDG_CONFIG_HOME=$tmp/config XDG_DATA_HOME=$tmp/data
export XDG_STATE_HOME=$tmp/state XDG_CACHE_HOME=$tmp/cache XDG_RUNTIME_DIR=$tmp/run
mkdir -m 700 "$tmp"/{config,data,state,cache,run}
for theme in "$PWD"/themes/Alpental-{Dark,Light}.ron; do
    dbus-run-session -- cosmic-settings appearance import "$theme"
    dbus-run-session -- cosmic-settings appearance export "$tmp/export.ron"
    # Missing fields can be silently ignored during import.
    grep -E 'name:|#[[:xdigit:]]{8}|frosted[:_]' "$theme" > "$tmp/expected"
    grep -Fxf "$tmp/expected" "$tmp/export.ron" > "$tmp/actual"
    diff -u <(sort "$tmp/expected") <(sort "$tmp/actual")
done
