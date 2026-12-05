#!/bin/sh
# Rebuild the pages from src/*.md. Needs pandoc.
set -e
cd "$(dirname "$0")"
for f in privacy support; do
  title=$(grep -m1 '^title:' "src/$f.md" | sed 's/title: //')
  pandoc -s --from markdown-smart+hard_line_breaks --to html5 -H src/style.css --metadata pagetitle="$title" "src/$f.md" -o "$f/index.html" 2>/dev/null
done
