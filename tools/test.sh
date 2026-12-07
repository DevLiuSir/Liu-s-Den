#!/usr/bin/env bash
set -eu

DEST="_site"
if [[ -n ${1:-} && -d ${1:-} ]]; then
  DEST="$1"
fi

if [[ ! -d "$DEST" ]]; then
  echo "Error: Site directory '$DEST' does not exist." >&2
  exit 1
fi

bundle exec htmlproofer "$DEST" \
  --disable-external \
  --ignore-missing-alt \
  --allow-hash-href \
  --ignore-urls "/cdn\.jsdelivr\.net/,/^\/Liu-s-Den\//,/\/tags\//,/\/categories\//"
