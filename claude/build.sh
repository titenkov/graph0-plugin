#!/bin/sh
# Builds claude/graph0, the plugin for Claude's directory. The directory takes hooks and extra files only
# from Verified organizations, and no plugin may read Claude's own memory, so "Sync my Graph0" stays out.
set -eu
cd "$(dirname "$0")/.."
from=plugins/graph0
to=claude/graph0
mkdir -p "$to/skills/shared-context"
cp "$from/.claude-plugin/icon.png" "$to/.claude-plugin/icon.png"
cp LICENSE "$to/LICENSE"
sed -e 's/, "Sync my Graph0"//' -e '/^- When a Graph0 hook asks/,/^  only when/d' "$from/skills/shared-context/SKILL.md" |
  awk '/^## /{skip = /"Sync my Graph0"/} !skip' > "$to/skills/shared-context/SKILL.md"
version=$(sed -n 's/^  "version": "\(.*\)",$/\1/p' "$from/.claude-plugin/plugin.json")
sed -i.bak "s/^  \"version\": .*/  \"version\": \"$version\",/" "$to/.claude-plugin/plugin.json"
rm "$to/.claude-plugin/plugin.json.bak"
