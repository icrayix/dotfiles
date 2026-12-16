#!/bin/sh
# Make the focused workspace "code". A workspace holds a single name, so the
# focused workspace's old name (e.g. "side") is handed to the previous "code"
# workspace instead of being overwritten. The temp name keeps the old workspace
# named throughout; unnaming an empty workspace makes niri delete it.
cur=$(niri msg -j workspaces | jq -r '.[] | select(.is_focused) | .name // empty')
[ "$cur" = code ] && exit 0

niri msg action set-workspace-name --workspace code __old_code
niri msg action set-workspace-name code
if [ -n "$cur" ]; then
    niri msg action set-workspace-name --workspace __old_code "$cur"
else
    niri msg action unset-workspace-name __old_code
fi
