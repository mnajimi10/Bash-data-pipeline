#!/usr/bin/env bash
set -euo pipefail

# Se placer à la racine du projet pour que les chemins relatifs soient stables.
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

source config/pipeline.conf
input_file=${1:-$INPUT_FILE}
output_file="$OUTPUT_DIR/transactions_clean.csv"
summary_file="$OUTPUT_DIR/summary.txt"

mkdir -p "$OUTPUT_DIR" "$LOG_DIR"
log_file="$LOG_DIR/pipeline_$(date +%Y%m%d_%H%M%S).log"

{
  echo "[$(date '+%F %T')] Démarrage du pipeline"
  ./scripts/validate.sh "$input_file"
  ./scripts/transform.sh "$input_file" "$output_file"
  data_rows=$(($(wc -l < "$output_file") - 1))
  total=$(awk -F',' 'NR > 1 { sum += $4 } END { printf "%.2f", sum }' "$output_file")
  {
    echo "lignes_valides=$data_rows"
    echo "montant_total=$total"
  } > "$summary_file"
  echo "Résultat: $output_file"
  echo "Résumé: $summary_file"
  echo "[$(date '+%F %T')] Pipeline terminé"
} 2>&1 | tee "$log_file"
