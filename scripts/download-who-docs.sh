#!/usr/bin/env bash
# Reproduce the WHO blood-donation corpus used by the Context Grounding index.
# Downloads the three source PDFs into ../who-docs/ (git-ignored).
# These are public WHO IRIS publications.
set -euo pipefail

OUT="$(cd "$(dirname "$0")/.." && pwd)/who-docs"
mkdir -p "$OUT"
UA="Mozilla/5.0"

# name|IRIS bitstream content URL
DOCS=(
  "who-blood-donor-selection-2012.pdf|https://iris.who.int/server/api/core/bitstreams/440f386c-facc-4ac1-85d4-6a1775d9469c/content"
  "who-donor-counselling-2014.pdf|https://iris.who.int/server/api/core/bitstreams/da558907-1cbc-40ea-a592-e4f38c5a7149/content"
  "who-phlebotomy-best-practices-2010.pdf|https://iris.who.int/server/api/core/bitstreams/10682984-b7a0-4e4b-bd32-0cbc7d22136b/content"
)

for entry in "${DOCS[@]}"; do
  name="${entry%%|*}"; url="${entry##*|}"
  echo "Downloading $name ..."
  curl -sL -A "$UA" -o "$OUT/$name" "$url"
  file "$OUT/$name" | grep -qi pdf && echo "  OK: $name" || { echo "  FAILED (not a PDF): $name"; exit 1; }
done

echo "Done. Corpus in $OUT"
# If IRIS bitstream UUIDs change, re-resolve from the handle pages:
#   donor selection : https://iris.who.int/handle/10665/76724
#   counselling     : https://iris.who.int/handle/10665/163001
#   phlebotomy      : https://iris.who.int/handle/10665/44294
