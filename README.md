# 🛡️ AutoWebScanner : OWASP ZAP in Docker

Un script de détection automatisée de vulnérabilités web, propulsé par Python, Bash et l'API OWASP ZAP, le tout packagé sous Docker pour une exécution sans friction.

## ⚠️ Avertissement Légal
**Cet outil a été conçu uniquement pour un usage éducatif et pour tester des systèmes sur lesquels vous avez une autorisation explicite.** Les auteurs déclinent toute responsabilité en cas de mauvaise utilisation de cet outil. Ne scannez jamais une cible sans accord préalable.

## 🚀 Fonctionnalités
- Scan actif et passif via OWASP ZAP.
- Conteneurisation complète (Aucune dépendance locale requise à part Docker).
- Génération de rapports automatiques (HTML/JSON).

## 🛠️ Installation & Utilisation

1. Clonez le dépôt :
   `git clone https://github.com/votre-nom/autowebscanner.git`
2. Lancez le scan via Docker :
   `docker build -t autowebscanner .`
   `docker run -v $(pwd)/reports:/app/reports autowebscanner --target https://votre-cible-autorisee.com`

## 🏗️ Architecture
- `scan.py` : Pilote l'API ZAP.
- `entrypoint.sh` : S'assure que le démon ZAP est prêt avant de lancer le scan Python.