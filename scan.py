import time
import os
from zapv2 import ZAPv2

# Configuration via variables d'environnement (pour rester générique)
# Si TARGET_URL n'est pas fourni, le script s'arrête.
TARGET_URL = os.environ.get('TARGET_URL')
if not TARGET_URL:
    print("[-] Erreur : La variable d'environnement TARGET_URL n'est pas définie.")
    exit(1)

ZAP_URL = 'http://127.0.0.1:8080'
REPORT_DIR = '/app/reports'

# Initialisation de la connexion à l'API ZAP
# Pas de clé d'API car elle est désactivée dans le entrypoint.sh
zap = ZAPv2(proxies={'http': ZAP_URL, 'https': ZAP_URL})

print(f"[+] Accès à la cible : {TARGET_URL}")
zap.urlopen(TARGET_URL)
time.sleep(2)

print(f"[+] Lancement du Spider (exploration) sur {TARGET_URL}")
scan_id = zap.spider.scan(TARGET_URL)
time.sleep(2)

# Boucle d'attente pour le Spider
while int(zap.spider.status(scan_id)) < 100:
    print(f"Spider en cours : {zap.spider.status(scan_id)}%")
    time.sleep(2)
print("[+] Spider terminé !")

print(f"[+] Lancement du Active Scan sur {TARGET_URL}")
scan_id = zap.ascan.scan(TARGET_URL)

# Boucle d'attente pour le Active Scan
while int(zap.ascan.status(scan_id)) < 100:
    print(f"Active Scan en cours : {zap.ascan.status(scan_id)}%")
    time.sleep(5)
print("[+] Active Scan terminé !")

# Génération du rapport
print("[+] Génération du rapport HTML...")
report_html = zap.core.htmlreport()
report_path = os.path.join(REPORT_DIR, 'zap_report.html')

with open(report_path, 'w') as f:
    f.write(report_html)

print(f"[+] Scan terminé. Rapport disponible ici : {report_path}")