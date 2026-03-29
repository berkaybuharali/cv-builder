#!/bin/bash
# Build 1-page CV PDF
# Usage: bash scripts/build_onepager.sh [COMPANY_NAME]

COMPANY="${1:-Company}"
TIMESTAMP=$(date +%Y%m%d_%H%M)
INPUT="cv-${COMPANY}-onepager.md"
OUTPUT="cv-onepager-${COMPANY}-${TIMESTAMP}.pdf"

if [ ! -f "$INPUT" ]; then
  echo "Error: $INPUT not found"; exit 1
fi

pandoc "$INPUT" \
  --from markdown --to html5 \
  --pdf-engine=weasyprint \
  --css styles/cv-onepage.css \
  --metadata title="CV" \
  -o "$OUTPUT" \
  && ln -sf "$OUTPUT" "cv-onepager-${COMPANY}-latest.pdf" \
  && echo "Built: $OUTPUT"
