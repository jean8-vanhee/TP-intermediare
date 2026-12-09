# TP WordPress + Zabbix avec Docker

VM Debian minimaliste sur Proxmox. Docker installe WordPress (site web) et Zabbix (supervision).

## Utilisation

1. Recuperer le projet :
git clone https://github.com/jean8-vanhee/TP-intermediare.git
cd TP-intermediare

2. Installer Docker et Docker Compose :
./install_docker.sh

3. Lancer WordPress et Zabbix :
docker compose up -d

## Acces (mapping de ports)

- WordPress : http://IP_VM:8080
- Zabbix : http://IP_VM:8081 (identifiants : Admin / zabbix)

IP_VM s'obtient avec la commande : hostname -I
Au premier lancement, attendre 5 a 10 minutes : Zabbix prepare sa base de donnees.

## Exploitation

- Voir l'etat des conteneurs : docker compose ps
- Voir les logs : docker compose logs -f
- Arreter : docker compose stop
- Redemarrer : docker compose start
- Supprimer les conteneurs : docker compose down
- Supprimer aussi les donnees : docker compose down -v

## Contenu du depot

- install_docker.sh : installe Docker et Docker Compose
- docker-compose.yml : decrit les 5 conteneurs (WordPress, Zabbix, 2 bases de donnees)
