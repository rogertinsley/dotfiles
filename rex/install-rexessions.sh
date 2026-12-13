#!/usr/bin/env bash
set -euo pipefail

config_dir=${1:-"${XDG_CONFIG_HOME:-$HOME/.config}/rex"}
plugins_dir="$config_dir/plugins"
plugin_dir="$plugins_dir/rexessions"

if [[ -f "$plugin_dir/init.lua" && -x "$plugin_dir/scripts/picker.sh" && -x "$plugin_dir/scripts/preview.sh" ]]; then
  exit 0
fi
if [[ -e "$plugin_dir" || -L "$plugin_dir" ]]; then
  printf 'Incomplete Rexessions installation at %s\n' "$plugin_dir" >&2
  exit 1
fi

revision=204500b4af38b8087c0c66fd1a519c90cbd9a4a8
source_url="https://raw.githubusercontent.com/omerxx/rexessions/$revision"
mkdir -p "$plugins_dir"
stage=$(mktemp -d "$plugins_dir/.rexessions.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT

mkdir "$stage/scripts"
for file in init.lua scripts/picker.sh scripts/preview.sh; do
  curl -fLsS "$source_url/$file" -o "$stage/$file"
done

sed '/^command -v "\$REXESSIONS_REX"/i\
# Rex can start the popup without Homebrew on its inherited PATH.\
if [[ -d /opt/homebrew/bin ]]; then\
    export PATH="${PATH:+$PATH:}/opt/homebrew/bin"\
fi\
' "$stage/scripts/picker.sh" > "$stage/scripts/picker-with-path.sh"
mv "$stage/scripts/picker-with-path.sh" "$stage/scripts/picker.sh"

chmod +x "$stage/scripts/picker.sh" "$stage/scripts/preview.sh"
perl -e 'rename($ARGV[0], $ARGV[1]) or die "Unable to install Rexessions: $!\n"' "$stage" "$plugin_dir"
