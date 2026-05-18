"""Script d'injection des données de jeu dans la base.
Remplir selon vos sources (CSV, scraping, API).
"""
import argparse
import csv


def main():
    parser = argparse.ArgumentParser(description='Parse game data and insert into DB')
    parser.add_argument('--source', help='Chemin du fichier source', required=False)
    args = parser.parse_args()
    print(f"Placeholder: parser pour {args.source}")


if __name__ == '__main__':
    main()
