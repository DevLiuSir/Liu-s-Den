#!/bin/bash
set -eu

DEST=_site

if [[ -n ${1:-} && -d ${1:-} ]]; then
  DEST="$1"
fi

bundle exec htmlproofer "$DEST" \
  --disable-external \
  --ignore-missing-alt \
  --allow-hash-href \
  --ignore-urls "/cdn\.jsdelivr\.net/,/\/(tags|categories)\//"
