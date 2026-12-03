# Pipeline CSV en Bash

Petit projet progressif pour pratiquer le Bash dans un contexte data engineering.

## Arborescence

- `data/raw/` : fichiers CSV reçus en entrée.
- `data/processed/` : résultats nettoyés.
- `logs/` : journaux d'exécution.
- `scripts/` : scripts du pipeline.
- `config/pipeline.conf` : paramètres simples du pipeline.

## Prérequis

Bash et les utilitaires Unix classiques (`awk`, `date`, `mkdir`, `tee`). Sous Windows, utilise WSL ou Git Bash. Depuis ce dossier, rends les scripts exécutables avec `chmod +x scripts/*.sh`.

## Première exécution

```bash
./scripts/run_pipeline.sh
```

Le pipeline vérifie le CSV, retire les lignes sans identifiant ou montant, puis calcule quelques statistiques. Le fichier d'entrée fourni est un jeu de données fictif.

## Exercices

1. Lance le pipeline et lis les scripts pour repérer variables, fonctions, conditions, arguments, redirections et codes de sortie.
2. Ajoute un CSV en argument : `./scripts/run_pipeline.sh chemin/vers/fichier.csv`.
3. Rejette les montants non numériques et compte les lignes rejetées.
4. Ajoute une statistique par catégorie avec `awk`.
5. Ajoute une option `--help` et gère les erreurs avec des codes de sortie distincts.
6. Écris un petit script de test avec plusieurs fichiers d'entrée, dont un vide et un mal formé.

Le pipeline utilise `awk` et suppose que les champs CSV ne contiennent pas de virgules échappées ou de guillemets complexes. C'est volontaire pour commencer : le format CSV complet nécessite un parseur dédié.
