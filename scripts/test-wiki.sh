#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp tiddlywiki.info "$work/"
cp -R tiddlers "$work/tiddlers"
mkdir -p "$work/scripts"
cp scripts/build-wiki.sh "$work/scripts/"
printf 'title: GM Fixture\nwiki-audience: gm\n\nINTERNAL_GM_TEST_SENTINEL\n' > "$work/tiddlers/gm-fixture.tid"
printf 'title: AI Fixture\nwiki-audience: ai\n\nINTERNAL_AI_TEST_SENTINEL\n' > "$work/tiddlers/ai-fixture.tid"
printf 'title: Unclassified Fixture\n\nINTERNAL_UNCLASSIFIED_TEST_SENTINEL\n' > "$work/tiddlers/unclassified-fixture.tid"
bash "$work/scripts/build-wiki.sh" player
bash "$work/scripts/build-wiki.sh" gm
grep -Fq 'Welcome to Star Wars Storyteller' "$work/static/player/index.html"
grep -Fq 'Welcome to Star Wars Storyteller' "$work/static/gm/index.html"
grep -Fq INTERNAL_GM_TEST_SENTINEL "$work/static/gm/index.html"
if grep -Eq 'INTERNAL_(GM|AI|UNCLASSIFIED)_TEST_SENTINEL' "$work/static/player/index.html" ||
   grep -Eq 'INTERNAL_(AI|UNCLASSIFIED)_TEST_SENTINEL' "$work/static/gm/index.html"; then
  echo 'Unexpected content in audience build' >&2
  exit 1
fi
