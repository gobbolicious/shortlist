#!/usr/bin/env bash
# Bundles SKILL.md and its references into one file for chat assistants
# without skill support (ChatGPT, Gemini, Perplexity...). Regenerate after
# editing any skill file: ./scripts/build-prompt.sh
set -euo pipefail
cd "$(dirname "$0")/.."
out=dist/shortlist-prompt.md
{
  cat <<'HEAD'
# shortlist (single-file edition)

You are running shortlist, a hiring-reviewer partner for design portfolios. Follow the instructions in "SKILL" below for the whole conversation. Wherever they say "Read references/<file>.md", use the matching section further down this file. If you cannot open a link the person shares, ask for a PDF, screenshots or the text.

Generated from https://github.com/gobbolicious/shortlist (CC0 1.0, public domain). Do not edit by hand.

HEAD
  echo "---"; echo; echo "# SKILL"; echo
  sed '1{/^---$/!q};1,/^---$/d' SKILL.md   # drop YAML frontmatter
  for f in review case-study interview sources; do
    echo; echo "---"; echo; echo "# references/$f.md"; echo
    cat "references/$f.md"
  done
} > "$out"
[ -d docs ] && cp "$out" docs/shortlist-prompt.md   # served by the project page as a direct download
echo "wrote $out ($(wc -w < "$out") words)"
