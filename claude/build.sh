#!/bin/sh
# Copies the icon, license and version into claude/graph0, the plugin for Claude's directory. Its skill is its
# own: the directory takes no hooks from us, no reading of Claude's memory, no saving the user didn't ask for
# and no instructions fetched from a server.
set -eu
cd "$(dirname "$0")/.."
from=plugins/graph0
to=claude/graph0
cp "$from/.claude-plugin/icon.png" "$to/.claude-plugin/icon.png"
cp LICENSE "$to/LICENSE"
version=$(sed -n 's/^  "version": "\(.*\)",$/\1/p' "$from/.claude-plugin/plugin.json")
sed -i.bak "s/^  \"version\": .*/  \"version\": \"$version\",/" "$to/.claude-plugin/plugin.json"
rm "$to/.claude-plugin/plugin.json.bak"
