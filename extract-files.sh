#!/bin/bash
#
# extract-files.sh - populate vendor/asus/ASUS_X00RD/proprietary from a
# stock vendor tree, using proprietary-files.txt.
#
# Usage:
#   ./extract-files.sh [SOURCE_VENDOR_DIR] [DEST_DIR]
#
# SOURCE_VENDOR_DIR defaults to ../../../work/vendor_extract (the vendor
# image extracted from the stock A10 firmware), DEST_DIR defaults to
# vendor/asus/ASUS_X00RD/proprietary.
#
set -e

DEVICE_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$DEVICE_DIR/../../.." && pwd)"

SRC="${1:-$ROOT_DIR/work/vendor_extract}"
DEST="${2:-$ROOT_DIR/vendor/asus/ASUS_X00RD/proprietary}"

if [ ! -d "$SRC" ]; then
    echo "ERROR: source vendor dir not found: $SRC" >&2
    echo "Extract the vendor image from the stock firmware first." >&2
    exit 1
fi

echo "Extracting blobs from $SRC"
echo "                 to $DEST"

while IFS= read -r line; do
    case "$line" in
        ''|'#'*) continue ;;
    esac
    path="${line%%|*}"
    if [ ! -e "$SRC/$path" ] && [ ! -L "$SRC/$path" ]; then
        echo "  missing: $path" >&2
        continue
    fi
    mkdir -p "$DEST/$(dirname "$path")"
    rm -rf "$DEST/$path"
    cp -a "$SRC/$path" "$DEST/$path"
done < "$DEVICE_DIR/proprietary-files.txt"

echo "Done."
