# Site statique

Version déjà construite et chiffrée. La clé de lecture n'est pas dans ce dépôt et ne doit jamais y entrer.

- Essai local : `docker compose up --build`, puis http://127.0.0.1:8080
- Railway : `railway up`, ou relier ce dépôt au service. Le `Dockerfile` est détecté et le port vient de `PORT`.
- Nouvelle version : remplacer le contenu de `site/`, puis redéployer.
