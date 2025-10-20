#!/bin/bash

# Note: making the -db isn't actually needed, can just pass -subject path/to/fasta
blastn -db db/refdb -perc_identity 99 -outfmt '6 bitscore pident length slen stitle' ${1:+-query} "$@" | sort -nr
