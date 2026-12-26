#!/bin/sh
# 直下に project.godot を置くと取り込み先の書き出しから外れるため、一時プロジェクトで検証する。
set -eu

addon_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
godot_bin=${GODOT_BIN:-$(command -v godot 2>/dev/null || echo /Applications/Godot.app/Contents/MacOS/Godot)}
work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

mkdir -p "$work_dir/addons/gmorn_button"
cp "$addon_dir"/*.gd "$addon_dir"/*.gdshader "$addon_dir"/plugin.cfg "$work_dir/addons/gmorn_button/"
cp "$addon_dir/verify.gd" "$work_dir/verify.gd"

cat > "$work_dir/project.godot" <<'PROJECT'
config_version=5

[application]

config/name="GMornButton Verify"
config/features=PackedStringArray("4.7")
PROJECT

"$godot_bin" --headless --path "$work_dir" --script verify.gd
