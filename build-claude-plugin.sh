#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

usage="Usage: $0 ubikron|mimic staging|live"
if [ $# -ne 2 ]; then
  echo "$usage" >&2
  exit 1
fi

plugin="$1"
target="$2"

case "$plugin/$target" in
  ubikron/staging)
    server_url="https://ubikron.florianstoica.com/api/mcp"
    plugin_name="ubikron-staging"
    display_name="Ubikron (staging)"
    ;;
  ubikron/live)
    server_url="https://deckard.ubikron.com/api/mcp"
    plugin_name="ubikron"
    display_name="Ubikron"
    ;;
  mimic/staging)
    server_url="https://ubikron-mimic.florianstoica.com/api/mcp"
    plugin_name="mimic-staging"
    display_name="Mimic (staging)"
    ;;
  mimic/live)
    server_url="https://mimic.ubikron.com/api/mcp"
    plugin_name="mimic"
    display_name="Mimic"
    ;;
  *)
    echo "Unknown plugin or target '$plugin $target'. $usage" >&2
    exit 1
    ;;
esac

out_dir="$PWD/dist"
out_zip="$out_dir/$plugin-claude-plugin-$target.zip"
work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT

cp -R "$plugin" "$work_dir/$plugin_name"
cd "$work_dir/$plugin_name"

jq --arg name "$plugin_name" --arg display_name "$display_name" \
  'del(.userConfig) | .name = $name | .displayName = $display_name' \
  .claude-plugin/plugin.json > plugin.json.tmp
mv plugin.json.tmp .claude-plugin/plugin.json

jq -n --arg server "$plugin" --arg url "$server_url" \
  '{mcpServers: {($server): {type: "http", url: $url}}}' > .mcp.json

find . -name .DS_Store -delete

mkdir -p "$out_dir"
rm -f "$out_zip"
cd "$work_dir"
zip -qr "$out_zip" "$plugin_name"

echo "Built $out_zip for $server_url"
