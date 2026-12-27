#!/bin/sh
# Makes this copy again from the archive NIST published, or shows that the
# copy is that archive: the archive is fetched from the address the file
# SOURCE names in its first line, refused unless its SHA-256 is the one in
# the second, and unpacked.
#
#   sh tools/make.sh          writes every file of the archive beside
#                             SOURCE, and MANIFEST.tsv
#   sh tools/make.sh --check  sets every file of the archive against the
#                             one kept, byte for byte, and names any that
#                             differ, is missing, or is kept and is not in
#                             the archive; ends with 1 where one is
#
# It wants curl, sha256sum, gzip and tar, and writes nothing outside this
# repository but a folder it makes for the time and takes away.
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
url=$(sed -n 1p "$here/SOURCE")
hash=$(sed -n 2p "$here/SOURCE")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

curl -sS -L -o "$work/archive" "$url"
found=$(sha256sum "$work/archive" | cut -c1-64)
if [ "$found" != "$hash" ]; then
  echo "The archive fetched has the SHA-256 $found, and SOURCE names $hash." >&2
  exit 1
fi
mkdir "$work/files"
gzip -dc "$work/archive" | tar -xf - -C "$work/files"

if [ "${1:-}" = --check ]; then
  differing=0
  for file in "$work"/files/*; do
    name=$(basename "$file")
    if [ ! -f "$here/$name" ]; then echo "$name is in the archive and is not kept."; differing=$((differing + 1))
    elif ! cmp -s "$file" "$here/$name"; then echo "$name is not what the archive has."; differing=$((differing + 1)); fi
  done
  for file in "$here"/*.FOR "$here"/*.DAT; do
    name=$(basename "$file")
    if [ ! -f "$work/files/$name" ]; then echo "$name is kept and is not in the archive."; differing=$((differing + 1)); fi
  done
  count=$(ls "$work/files" | wc -l | tr -d ' ')
  if [ "$differing" -eq 0 ]; then echo "The copy is the archive: $count files, each byte for byte."; exit 0; fi
  echo "The copy is not the archive: $differing files differ."; exit 1
fi

cp "$work"/files/* "$here/"
(cd "$work/files" && for name in *; do printf '%s\t%s\t%s\n' "$name" "$(wc -c < "$name" | tr -d ' ')" "$(sha256sum "$name" | cut -c1-64)"; done) > "$here/MANIFEST.tsv"
echo "$(ls "$work/files" | wc -l | tr -d ' ') files written."
