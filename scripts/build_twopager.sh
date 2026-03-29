#!/bin/bash
# Build 2-page CV PDF
# Usage: bash scripts/build_twopager.sh [COMPANY_NAME]

COMPANY="${1:-Company}"
TIMESTAMP=$(date +%Y%m%d_%H%M)
INPUT="cv-${COMPANY}-twopager.md"
OUTPUT="cv-twopager-${COMPANY}-${TIMESTAMP}.pdf"

if [ ! -f "$INPUT" ]; then
  echo "Error: $INPUT not found"; exit 1
fi

pandoc "$INPUT" \
  --from markdown --to html5 \
  --pdf-engine=weasyprint \
  --css styles/cv-twopage.css \
  --metadata title="CV" \
  -o "$OUTPUT" \
  && ln -sf "$OUTPUT" "cv-twopager-${COMPANY}-latest.pdf" \
  && echo "Built: $OUTPUT"
