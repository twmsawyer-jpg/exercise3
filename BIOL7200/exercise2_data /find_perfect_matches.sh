#!/usr/bin/env bash
# Usage: ./find_perfect_matches.sh <query file> <subject file> <output file>


query="$1"
subject="$2"
output="$3"


blastn -query "$query" -subject "$subject" -task blastn-short -outfmt "6 qseqid sseqid pident length qlen slen" > blast_output
awk '$3 == 100 && $4 == $5 {print}' blast_output > "$output"

count=$(wc -l < "$output")
echo "Number of perfect matches: $count"

rm blast_output

OR

#!/bin/bash

query=$1
subject=$2
outfile=$3

grep -of $query $subject 

blastn -query $query -subject $subject -outfmt '6 qlen length pident' -task blastn-short | awk '$1 == $2 && $3 == 100' > $outfile

wc -l $outfile