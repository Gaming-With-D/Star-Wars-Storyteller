#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
case "${1:-}" in player|gm) ;; *) echo 'usage: build-wiki.sh player|gm' >&2; exit 2;; esac
npx --yes --package=tiddlywiki@5.3.8 tiddlywiki . --build "$1"
test -s "static/$1/index.html"
