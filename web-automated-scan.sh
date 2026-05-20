#!/bin/bash

# Configuration
ZAP_PORT=8080
ZAP_HOST="127.0.0.1"

echo "[+] Démarrage du démon ZAP sur $ZAP_HOST:$ZAP_PORT..."
# Démarrage de ZAP en mode headless (sans interface graphique). 
# api.disablekey=true est utilisé ici pour faciliter l'automatisation locale dans le conteneur.
/zap/zap.sh -daemon -host $ZAP_HOST -port $ZAP_PORT -config api.disablekey=true &

# Fonction pour vérifier si ZAP est prêt
wait_for_zap() {
    echo "[+] En attente de l'initialisation de l'API ZAP..."
    while ! curl -s "http://$ZAP_HOST:$ZAP_PORT" > /dev/null; do
        sleep 2
    done
    echo "[+] API ZAP prête !"
}

wait_for_zap

# Lancement du script Python principal
echo "[+] Lancement du scan automatisé..."
python3 /app/scan.py

# Arrêt propre de ZAP à la fin du script
echo "[+] Arrêt de ZAP..."
curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/core/action/shutdown/" > /dev/null