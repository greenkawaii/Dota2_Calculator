# Calculator

Structure de projet pour le calculateur Dota.

Arborescence :

- `database/init.sql` : script d'initialisation de la BDD
- `data_scripts/` : scraping, nettoyage, notebooks
- `app/` : code final, logique dans `core/`, images dans `assets/`

Usage rapide :

1. Placer les données dans `data_scripts/` puis exécuter `parse_game_data.py` pour remplir la BDD.
2. Lancer `python app/main.py` pour démarrer l'application (placeholder).
