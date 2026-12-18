# Star Wars Storyteller

A Star Wars tabletop game built on Geard Lif, designed for in-person play. The wiki is a TiddlyWiki built from version-controlled `.tid` files.

- Mark player tiddlers `wiki-audience: player`; only these and public wiki-system configuration are included on Pages (site root and `/player/`).
- `bash scripts/build-wiki.sh player` builds `static/player/index.html`.
- `bash scripts/build-wiki.sh gm` builds `static/gm/index.html` locally, adding `wiki-audience: gm` tiddlers from your local copy. AI and unclassified content are omitted by both builds.
- `bash scripts/test-wiki.sh` tests both audience builds. Node.js 22 with npm is used in CI.

**The public repository is not access control.** Do not commit GM secrets, unpublished campaign materials, or private notes. Keep actual GM tiddlers in a private working copy or private repository; system tiddlers (`$:/`) are wiki configuration and must be public-safe. Pages never publishes a GM HTML build.

GitHub Pages must use **GitHub Actions** as its source. After main changes, the deployment workflow independently verifies the wiki and publishes only the player HTML.

Start with the [Storyteller Skills draft](tiddlers/Storyteller_Skills.tid).
