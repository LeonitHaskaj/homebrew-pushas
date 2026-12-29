#!/usr/bin/env bash
# Points Casks/pushas.rb at a PushAs release: the latest, or the one given.
set -euo pipefail
cd "$(dirname "$0")"
repo=LeonitHaskaj/PushAs-releases
file=Casks/pushas.rb
new=${1:-$(gh release view --repo "$repo" --json tagName --jq .tagName)}
new=${new#v}
[[ $new =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "\"$new\" isn't a version"; exit 1; }
old=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$file")
hash=$(gh release view "v$new" --repo "$repo" --json assets --jq ".assets[] | select(.name == \"PushAs_${new}_universal.dmg\") | .digest")
[[ $hash =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "v$new has no macOS disk image with a checksum"; exit 1; }
# Written this way because sed -i differs on macOS.
sed "s/^  version \"$old\"/  version \"$new\"/; s/^  sha256 \"[0-9a-f]*\"/  sha256 \"${hash#sha256:}\"/" "$file" > "$file.new"
mv "$file.new" "$file"
echo "$old -> $new"
