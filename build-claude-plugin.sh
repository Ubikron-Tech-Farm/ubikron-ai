#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

usage="Usage: $0 staging|live"
if [ $# -ne 1 ]; then
  echo "$usage" >&2
  exit 1
fi

case "$1" in
  staging)
    server_url="https://ubikron.florianstoica.com/api/mcp"
    plugin_name="ubikron-staging"
    display_name="Ubikron (staging)"
    ;;
  live)
    server_url="https://deckard.ubikron.com/api/mcp"
    plugin_name="ubikron"
    display_name="Ubikron"
    ;;
  *)
    echo "Unknown target '$1'. $usage" >&2
    exit 1
    ;;
esac

out_dir="$PWD/dist"
out_zip="$out_dir/ubikron-claude-plugin-$1.zip"
work_dir="$(mktemp -d)"
trap 'rm -rf "$work_dir"' EXIT

cp -R ubikron "$work_dir/$plugin_name"
cd "$work_dir/$plugin_name"

jq --arg name "$plugin_name" --arg display_name "$display_name" \
  'del(.userConfig) | .name = $name | .displayName = $display_name' \
  .claude-plugin/plugin.json > plugin.json.tmp
mv plugin.json.tmp .claude-plugin/plugin.json

jq -n --arg url "$server_url" \
  '{mcpServers: {ubikron: {type: "http", url: $url}}}' > .mcp.json

find . -name .DS_Store -delete

mkdir -p "$out_dir"
rm -f "$out_zip"
cd "$work_dir"
zip -qr "$out_zip" "$plugin_name"

echo "Built $out_zip for $server_url"
