#!/usr/bin/env sh
# Installs Agent Team Kit into ~/.claude. Never overwrites a file you already have.
# Usage: sh install.sh              (asks which pack)
#        sh install.sh marketing    (marketing, content or both)
set -e
src=$(cd "$(dirname "$0")" && pwd)
dst="$HOME/.claude"

shared="fact-checker coach"
marketing="research-lead strategy-lead seo-lead ads-lead copywriter email-writer website-lead landing-page-lead designer design-critic"
content="news-scout content-writer content-designer publisher content-analyst"

pack=${1:-}
if [ -z "$pack" ]; then
  printf 'Which pack? marketing, content or both: '
  read -r pack
fi
case "$pack" in
  marketing) agents="$marketing $shared"; skills="deliver" ;;
  content)   agents="$content $shared"; skills="content-week" ;;
  both)      agents="$marketing $content $shared"; skills="deliver content-week" ;;
  *) echo "Unknown pack '$pack'. Use marketing, content or both."; exit 1 ;;
esac

added=0; skipped=0
put() { # put <source in repo> <target under ~/.claude>
  if [ -e "$dst/$2" ]; then echo "skip   $dst/$2 (exists)"; skipped=$((skipped + 1)); return; fi
  mkdir -p "$(dirname "$dst/$2")"
  cp "$src/$1" "$dst/$2"
  echo "added  $dst/$2"
  added=$((added + 1))
}

for a in $agents; do put "agents/$a.md" "agents/$a.md"; put "lessons/$a.md" "lessons/$a.md"; done
for s in $skills; do put "skills/$s/SKILL.md" "skills/$s/SKILL.md"; done
for t in "$src"/templates/*; do n=$(basename "$t"); put "templates/$n" "agent-team-kit/templates/$n"; done

echo
echo "Done: $added added, $skipped skipped (already there, left untouched). Pack: $pack."
[ "$skipped" -gt 0 ] && echo "A skipped agent keeps YOUR version. Compare it with agents/ in this folder if you want the kit's."
echo "Restart Claude Code, then try /deliver or /content-week. See README.md for the quick start."
