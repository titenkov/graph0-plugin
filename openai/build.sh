#!/bin/sh
# Builds the ZIP for OpenAI's plugin directory. It takes no hooks, so this package leaves them out.
set -eu
cd "$(dirname "$0")/.."
out="$PWD/graph0-openai.zip"
dir=$(mktemp -d)
mkdir "$dir/.codex-plugin"
cp openai/plugin.json "$dir/.codex-plugin/plugin.json"
cp openai/mcp.json "$dir/.mcp.json"
cp -R openai/assets plugins/graph0/skills LICENSE "$dir/"
rm -f "$out"
(cd "$dir" && zip -qr "$out" .)
rm -r "$dir"
echo "$out"
