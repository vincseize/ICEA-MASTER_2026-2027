# ICEA-MASTER 2026-2027

Dépôt commun du Master ICEA, année 2026-2027. Chaque projet a son propre dossier et son propre README.

## Projets

| Projet | Dossier | Documentation |
|---|---|---|
| Vigie 972 | [vigie-972/](vigie-972/README.md) | [vigie-972/docs/](vigie-972/docs/README.md) |

## Récupérer le dépôt

```bash
git clone https://github.com/vincseize/ICEA-MASTER_2026-2027.git
cd ICEA-MASTER_2026-2027
```

## Travailler sur un projet

1. Mettre `main` à jour, puis créer une branche :
   ```bash
   git switch main
   git pull
   git switch -c prenom/ma-modification
   ```
2. Faire ses modifications dans le dossier du projet, puis les envoyer :
   ```bash
   git add vigie-972
   git commit -m "Description courte de la modification"
   git push -u origin prenom/ma-modification
   ```
3. Ouvrir une pull request vers `main` sur GitHub.
4. Le propriétaire du dépôt relit et fusionne.

Personne ne pousse directement sur `main`, à part le propriétaire.

## Ne jamais committer

Le dépôt est public. N'y mettre ni mot de passe, ni code d'accès, ni fichier `.env`, ni base de données, ni données personnelles.
