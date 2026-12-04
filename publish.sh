#!/bin/bash
# Publish this site to https://pages.nanzhang.me/ai-edu-ideas/
# Only the files listed below go online. Add new website files here.
# The version being replaced is kept in ~/Sites/pages/.trash/ on the Mac mini.
set -euo pipefail
cd "$(dirname "$0")"

stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT
mkdir "$stage/data"
cp index.html showcase.html app.js style.css "$stage/"
cp data/ideas.json "$stage/data/"

# Cloudflare and browsers keep .js and .css for hours, so link each version by its content.
version() { shasum "$1" | cut -c1-10; }
sed -i '' -E "s#href=\"style\.css(\?v=[^\"]*)?\"#href=\"style.css?v=$(version style.css)\"#; s#src=\"app\.js(\?v=[^\"]*)?\"#src=\"app.js?v=$(version app.js)\"#" "$stage/index.html"
for ref in "style.css?v=$(version style.css)" "app.js?v=$(version app.js)"; do
  grep -qF "\"$ref\"" "$stage/index.html" || { echo "ERROR: index.html no longer links $ref" >&2; exit 1; }
done

"$HOME/.claude/skills/deploy-page/scripts/deploy.sh" deploy "$stage" ai-edu-ideas --force
