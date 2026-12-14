#!/bin/sh
# Keep ~/git/dotfiles/plugins/xcode pointing at Xcode's exported Claude plugin.
# The export path includes the Xcode build number, so it moves when Xcode updates.
link="$HOME/git/dotfiles/plugins/xcode"

# Fast path (~10ms): the export folder is named after the Xcode build, so if
# the link already points at the current build's folder there's nothing to do.
dev=$(xcode-select -p 2>/dev/null) || exit 0
build=$(/usr/libexec/PlistBuddy -c 'Print :ProductBuildVersion' "$dev/../version.plist" 2>/dev/null)
expected="$HOME/Library/Developer/Xcode/CodingAssistant/ExportedPlugins/$build/claude"
[ -n "$build" ] && [ "$(readlink "$link" 2>/dev/null)" = "$expected" ] && [ -d "$expected" ] && exit 0

# Slow path: ask Xcode where the plugin is.
plugin=$(xcrun agent plugin path --plugin-format claude 2>/dev/null) || exit 0
dest="${plugin%/}"
[ -f "$dest/.claude-plugin/plugin.json" ] || exit 0

mkdir -p "$(dirname "$link")"

# A real directory here is a copy, not a link. Leave it alone.
[ -e "$link" ] && [ ! -L "$link" ] && exit 0

current=$(readlink "$link" 2>/dev/null || true)
[ "$current" = "$dest" ] && exit 0

ln -sfn "$dest" "$link"

# Plugins are scanned before this hook runs, so a new or changed link only
# takes effect after a reload.
echo '{"systemMessage": "Updated the Xcode plugin link in ~/git/dotfiles/plugins/xcode. Run /reload-plugins (or restart) to load it."}'
