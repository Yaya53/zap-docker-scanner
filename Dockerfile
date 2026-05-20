# Utilisation de l'image officielle de ZAP
FROM ghcr.io/zaproxy/zaproxy:stable

# Passage en root pour installer les dépendances Python
USER root

# Création du répertoire de travail
WORKDIR /app

# Copie des fichiers locaux dans le conteneur
COPY requirements.txt .
COPY scan.py .
COPY entrypoint.sh .

# Installation de la librairie Python pour l'API ZAP
RUN pip3 install --no-cache-dir -r requirements.txt

# Rendre le script d'entrée exécutable
RUN chmod +x entrypoint.sh

# Création du dossier pour les rapports
RUN mkdir /app/reports && chown -R zap:zap /app/reports

# Retour à l'utilisateur ZAP pour des raisons de sécurité
USER zap

# Point d'entrée
ENTRYPOINT ["/app/entrypoint.sh"]