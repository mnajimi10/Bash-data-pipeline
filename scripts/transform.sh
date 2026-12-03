#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <input.csv> <output.csv>" >&2
  exit 2
fi

input_file=$1
output_file=$2
mkdir -p "$(dirname "$output_file")"

awk -F',' '
  NR == 1 { print; next }
  $1 != "" && $4 ~ /^[0-9]+([.][0-9]+)?$/ { print; kept++ }
  END { printf "Lignes conservées: %d\n", kept > "/dev/stderr" }
' "$input_file" > "$output_file"
