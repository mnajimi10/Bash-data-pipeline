#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <csv-file>" >&2
  exit 2
fi

input_file=$1
if [[ ! -f "$input_file" ]]; then
  echo "ERROR: fichier introuvable: $input_file" >&2
  exit 1
fi

if [[ ! -s "$input_file" ]]; then
  echo "ERROR: fichier vide: $input_file" >&2
  exit 1
fi

header=$(head -n 1 "$input_file")
if [[ "$header" != "id,date,category,amount" ]]; then
  echo "ERROR: en-tête CSV inattendu" >&2
  exit 1
fi

echo "Validation OK: $input_file ($(($(wc -l < "$input_file") - 1)) lignes de données)"
