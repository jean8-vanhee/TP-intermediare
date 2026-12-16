# TP BILAN INTERMEDIAIRE

Vanhee Jean

Objectif :
Vous créez une VM Debian vide sur Proxmox. Sur cette VM, vous installez Docker avec le script. Docker lance ensuite WordPress et Zabbix chacun dans son « conteneur », en une seule commande. GitHub sert à stocker vos fichiers pour pouvoir les récupérer par `git clone`

Etape 1 :
Installation d’un VM minimaliste sur PROXMOX

!\[image.png](images/images.png)

Etape 2 : Installation de git et mise en place du script “docker.sh” pour installer docker et docker-compose

!\[image.png](images/image%201.png)

création du répertoire ou nous allons travaillé :

!\[image.png](images/image%202.png)

Script docker :

!\[image.png](images/image%203.png)

Nous allons ensuite taper la commande chmod +x install\_docker.sh pour donner au fichier le droit d'être lancé comme un programme.
et la taper la commande “./install\_docker.sh” lancer le script, qui installe Docker et Docker Compose.
—>

!\[image.png](images/image%204.png)

Docker et Docker Compose sont installés, dans leur dernière version
L'installation a réussi. Les deux dernières lignes le prouvent :

```
Docker version 29.10.1, build c48360f
Docker Compose version v5.8.1
```

Etape 3 : Installer sur votre VM Wordpress ainsi que Zabbix à l'aide de docker, vous exploiterez le mapping de ports (port de votre choix).

Nous allons installé Wordpress et zabbix grace a docker, il va nous permettre de créer donc des conteneur

```bash
cat > docker-compose.yml <<'EOF'
services:
  wp-db:
    image: mariadb:11
    environment:
      MARIADB\\\\\\\\\\\\\\\_ROOT\\\\\\\\\\\\\\\_PASSWORD: pass
      MARIADB\\\\\\\\\\\\\\\_DATABASE: wordpress
  wordpress:
    image: wordpress
    ports: \\\\\\\\\\\\\\\["8080:80"]
    environment:
      WORDPRESS\\\\\\\\\\\\\\\_DB\\\\\\\\\\\\\\\_HOST: wp-db
      WORDPRESS\\\\\\\\\\\\\\\_DB\\\\\\\\\\\\\\\_USER: root
      WORDPRESS\\\\\\\\\\\\\\\_DB\\\\\\\\\\\\\\\_PASSWORD: pass
  zbx-db:
    image: mysql:8.0
    command: --character-set-server=utf8mb4 --collation-server=utf8mb4\\\\\\\\\\\\\\\_bin --log-bin-trust-function-creators=1
    environment:
      MYSQL\\\\\\\\\\\\\\\_ROOT\\\\\\\\\\\\\\\_PASSWORD: pass
      MYSQL\\\\\\\\\\\\\\\_DATABASE: zabbix
      MYSQL\\\\\\\\\\\\\\\_USER: zabbix
      MYSQL\\\\\\\\\\\\\\\_PASSWORD: zabbix
  zabbix-server:
    image: zabbix/zabbix-server-mysql:ubuntu-7.0-latest
    environment:
      DB\\\\\\\\\\\\\\\_SERVER\\\\\\\\\\\\\\\_HOST: zbx-db
  zabbix-web:
    image: zabbix/zabbix-web-nginx-mysql:ubuntu-7.0-latest
    ports: \\\\\\\\\\\\\\\["8081:8080"]
    environment:
      DB\\\\\\\\\\\\\\\_SERVER\\\\\\\\\\\\\\\_HOST: zbx-db
      ZBX\\\\\\\\\\\\\\\_SERVER\\\\\\\\\\\\\\\_HOST: zabbix-server
EOF
```

lancement des Conteneurs :

La commande docker compose up -d lance toutes nos applications d'un seul coup. Elle commence par lire le fichier docker-compose.yml, qui contient la liste de ce qu'on veut installer, puis elle télécharge sur internet les applications dont on a besoin (WordPress, Zabbix et leurs bases de données). Ensuite, elle crée un réseau privé pour que ces applications puissent se parler entre elles, démarre les 5 conteneurs et ouvre les ports 8080 et 8081 pour qu'on puisse y accéder depuis notre navigateur. Le -d veut dire « en arrière-plan » : les applications tournent toutes seules

!\[image.png](images/image%205.png)

Les 5 conteneurs sont belle et bien démarré correctement

Nous pouvonsvérifier en utilisant la commande docker compose ps pour voir différent informations des centenaires

!\[image.png](images/image%206.png)

Un ptit point sur ce que l’ont a fait

Pour WordPress et Zabbix, on a écrit un seul fichier, docker-compose.yml, qui liste les 5 conteneurs à lancer : WordPress et sa base de données, puis Zabbix (serveur, interface web) et sa base de données. Avec la commande docker compose up -d, Docker a téléchargé ces conteneurs sur internet et les a démarrés en arrière-plan, sans rien installer à la main sur la VM. Grâce au mapping de ports, le port 8080 de la VM mène à WordPress et le port 8081 à Zabbix, ce qui permet de les ouvrir depuis votre navigateur avec http://IP\_VM:8080 et http://IP\_VM:8081

Vérification :
WORDPRESSE  :

!\[image.png](images/image%207.png)

ZABBIX :

!\[image.png](images/image%208.png)

Nous arrivons bien sur WORDPRESSE et sur ZABBIX avec la meme Ip mais avec les différent ports que nous avons configurer

Etape 4 : Création du repertoire sur Github.com

!\[image.png](images/image%209.png)

création du token :

1. Sur GitHub, cliquez sur votre photo, puis Settings.
2. Tout en bas à gauche, Developer settings, puis Personal access tokens, puis Tokens (classic).
3. Generate new token, puis Generate new token (classic).
4. Mettez un nom, cochez la case repo, puis Generate token.
5. Copiez le jeton tout de suite : il ne s'affichera plus.

!\[image.png](images/image%2010.png)

Nous allons donc ensuite push notre production sur github en rentrent bien les informations qui nous concerne ici nous allons donc le push sur le repertoire que nous avons créer

!\[image.png](images/image%2011.png)

Pour le push nous allons donc merttre notre identifiant ici “jean8-vanhee” ainsi que le mot de passe qui va etre le token que nous avons créer sur notre

!\[image.png](images/image%2012.png)

Nos fichiers sont envoyés sur bien envoyé sur le GitHub “ecriture des objet 100%” le prouve

Vérification sur Github :
Nous avons bien sur le repertoire TP-intermediare les fichiers docker-compose.yml et install\_docker.sh

!\[image.png](images/image%2013.png)

install\_docker.sh est le script qui installe Docker et Docker Compose sur une machine. Sans lui, la VM ne sait pas lancer de conteneurs. On le lance une seule fois, au début.

docker-compose.yml est la liste de ce qu'on veut lancer : WordPress, Zabbix et leurs 3 bases de données, avec leurs mots de passe et le mapping de ports (8080 et 8081). Docker Compose le lit pour tout démarrer d'un coup avec docker compose up -d.

Etape 5 : Compléter le [README.md](http://readme.md/) afin de détailler l'utilisation et exploitation de votre projet

Sur la machine nous allons mettre ce script  crée le fichier README.md avec tout ce texte dedans.

```bash
cat > README.md <<'EOF'
# TP WordPress + Zabbix avec Docker

VM Debian minimaliste sur Proxmox. Docker installe WordPress (site web) et Zabbix (supervision).

## Utilisation

1. Recuperer le projet :
git clone https://github.com/jean8-vanhee/TP-intermediare.git
cd TP-intermediare

2. Installer Docker et Docker Compose :
./install\\\\\\\\\\\\\\\_docker.sh

3. Lancer WordPress et Zabbix :
docker compose up -d

## Acces (mapping de ports)

- WordPress : http://IP\\\\\\\\\\\\\\\_VM:8080
- Zabbix : http://IP\\\\\\\\\\\\\\\_VM:8081 (identifiants : Admin / zabbix)

IP\\\\\\\\\\\\\\\_VM s'obtient avec la commande : hostname -I
Au premier lancement, attendre 5 a 10 minutes : Zabbix prepare sa base de donnees.

## Exploitation

- Voir l'etat des conteneurs : docker compose ps
- Voir les logs : docker compose logs -f
- Arreter : docker compose stop
- Redemarrer : docker compose start
- Supprimer les conteneurs : docker compose down
- Supprimer aussi les donnees : docker compose down -v

## Contenu du depot

- install\\\\\\\\\\\\\\\_docker.sh : installe Docker et Docker Compose
- docker-compose.yml : decrit les 5 conteneurs (WordPress, Zabbix, 2 bases de donnees)
EOF
```

Ceci est donc nécessaire car quelqun qui va venir sur votre github va dons savoir de quoi vous parlez et va donc en savoir plus sur le projet que nous avons réaliser avec différentes information

ensuite nous allons mettre ces commandes

```bash
git add README.md
git commit -m "Ajout du README"
git pus
```

!\[image.png](images/image%2014.png)

* git add README.md : on choisit le fichier à envoyer. Git ne prend pas les nouveaux fichiers tout seul, il faut lui dire lesquels préparer.
* git commit -m "Ajout du README" : on enregistre ce fichier dans l'historique de Git, avec un message qui explique ce qu'on a fait. À ce stade, il est encore seulement sur la VM.
* git push : on envoie cet enregistrement sur GitHub. Après cette commande, le README est visible en ligne et le correcteur le récupère avec son git clone.

