#!/bin/bash
#
# Using HTML-Proofer to test site.
#
# Requirement: https://github.com/gjtorikian/html-proofer
#
# Usage: bash tools/test.sh [indicated path]

set -e

DEST="_site"
URL_IGNORE="cdn.jsdelivr.net"

if [[ -n "$1" && -d "$1" ]]; then
  DEST="$1"
fi

if [[ ! -d "$DEST" ]]; then
  echo "Error: Site directory '$DEST' does not exist."
  exit 1
fi

echo "Running HTMLProofer on: $DEST"

bundle exec htmlproofer "$DEST" \
  --disable-external \
  --ignore-urls "$URL_IGNORE"
