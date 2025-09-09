#!/bin/bash
# Usage: change_headers.sh <input file> <output file>


INPUT="$1"
OUTPUT="$2"

ACCESSION=$(basename "$INPUT" .fna)

sed "s/^>/>${ACCESSION}|/" "$INPUT" > "$OUTPUT"
