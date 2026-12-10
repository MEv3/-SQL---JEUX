# TP1 - Découverte de MySQL et Docker

## 📋 Objectifs du TP

Ce TP vous permettra de :
- Découvrir ce qu'est une base de données relationnelle
- Maîtriser les requêtes SQL de base (SELECT, INSERT, UPDATE, DELETE)
- Comprendre les fonctions d'agrégation SQL
- Utiliser MySQL Workbench pour interroger une base de données
- Découvrir l'architecture Docker pour déployer des services
- (Bonus) Créer une interface web Flask pour visualiser les données

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────┐
│              VOTRE MACHINE (Hôte)                       │
│                                                         │
│  ┌────────────────┐      ┌──────────────────┐          │
│  │  MySQL         │      │   VSCode         │          │
│  │  Workbench     │◄────►│   (éditer code)  │          │
│  └────────┬───────┘      └──────────────────┘          │
│           │ Port 3306                                   │
│  ─────────┼─────────────────────────────────────────────│
│           │        DOCKER                               │
│           ▼                                             │
│  ┌─────────────────┐      ┌──────────────────┐         │
│  │  MySQL:8.0      │◄────►│   Flask          │         │
│  │  (port 3306)    │      │   (port 5000)    │         │
│  └────────┬────────┘      └──────────────────┘         │
│           │                                             │
│           ▼                                             │
│  ┌─────────────────┐                                   │
│  │  Volume         │                                   │
│  │  sql_mysql_data │ ← Persistance des données         │
│  └─────────────────┘                                   │
└─────────────────────────────────────────────────────────┘
```

---

## 🚀 Installation et démarrage

### Prérequis

- **Docker** et **Docker Compose** installés
- **MySQL Workbench** installé sur votre machine
- **Git** pour cloner le projet
- Un éditeur de code (VSCode recommandé)

### Étape 1 : Cloner le repository

```bash
git clone https://github.com/VOTRE_COMPTE/SQL.git
cd SQL
```

### Étape 2 : Démarrer l'environnement

```bash
docker-compose up -d
```

Cette commande va :
- Télécharger l'image MySQL 8.0
- Créer et démarrer le conteneur MySQL
- Créer une base de données vide nommée `jeux`
- Créer et démarrer le conteneur Flask
- Créer le volume pour persister les données

⚠️ **Important** : La base `jeux` sera créée mais **vide**. Vous devrez exécuter le script `jeux_video.sql` pour créer la table (voir section suivante).

### Étape 3 : Vérifier que tout fonctionne

```bash
docker-compose ps
```

Vous devriez voir :
```
NAME         IMAGE          STATUS
jeux_mysql   mysql:8.0      Up
jeux_flask   ...            Up
```

---

## 🔌 Connexion à MySQL Workbench

### Configuration de la connexion

1. Ouvrir **MySQL Workbench**
2. Cliquer sur **"+"** pour créer une nouvelle connexion
3. Remplir les informations :
   - **Connection Name** : `TP1 Docker MySQL`
   - **Hostname** : `localhost` (ou `127.0.0.1`)
   - **Port** : `3306`
   - **Username** : `student`
   - **Password** : `student` (cliquer sur "Store in Keychain")
4. Cliquer sur **"Test Connection"**
5. Si la connexion réussit, cliquer sur **"OK"**

### Se connecter et sélectionner la base

1. Double-cliquer sur la connexion `TP1 Docker MySQL`
2. Dans le panneau de gauche, sélectionner la base de données : `jeux`
3. **La base est vide** - vous devez maintenant créer la table

### Créer la table jeux_video

**Vous devez exécuter le script SQL fourni pour créer et remplir la table.**

#### Méthode 1 : Via MySQL Workbench (Recommandé)

1. Dans MySQL Workbench, aller dans **File → Open SQL Script**
2. Sélectionner le fichier **`jeux_video.sql`** à la racine du projet
3. Cliquer sur l'éclair ⚡ (Execute) pour exécuter tout le script
4. Vérifier que la table est créée :

```sql
SHOW TABLES;
```

Vous devriez voir :
```
+----------------+
| Tables_in_jeux |
+----------------+
| jeux_video     |
+----------------+
```

#### Méthode 2 : En ligne de commande (Alternative)

Depuis le dossier du projet sur votre machine :

```bash
docker exec -i tp_sql_mysql mysql -u student -pstudent jeux < jeux_video.sql
```

Vérifier :
```bash
docker exec tp_sql_mysql mysql -u student -pstudent jeux -e "SHOW TABLES;"
```

### Vérifier les données

Une fois le script exécuté, vérifiez que les jeux sont bien chargés :

```sql
SELECT * FROM jeux_video LIMIT 10;
```

Vous devriez voir 10 jeux vidéo avec leurs informations (nom, possesseur, console, prix, etc.)

---

## 📝 Workflow des Exercices

### Fichier de travail

Tous les exercices sont à compléter dans le fichier **`EXERCICES.sql`** situé à la racine du projet.

### Étapes à suivre

1. **Ouvrir le fichier** `EXERCICES.sql` avec VSCode ou votre éditeur
2. **Tester vos requêtes** dans MySQL Workbench avant de les copier
3. **Copier vos requêtes validées** dans `EXERCICES.sql`
4. **Sauvegarder régulièrement** le fichier

### Soumettre votre travail

Une fois vos exercices terminés :

```bash
# Ajouter le fichier au suivi Git
git add EXERCICES.sql

# Créer un commit
git commit -m "Complétion des exercices SQL"

# Pousser sur votre repository GitHub
git push origin main
```

### Conseils

- ✅ Testez TOUJOURS vos requêtes dans MySQL Workbench avant de les copier
- ✅ Vérifiez les résultats attendus indiqués dans les commentaires
- ✅ N'hésitez pas à faire plusieurs commits au fur et à mesure de votre progression
- ✅ Consultez le README pour les explications théoriques

---

## 📚 Exercices SQL

### Partie 1 : Recherche avec SELECT

**Mots-clés utiles** : `SELECT`, `FROM`, `WHERE`, `AND`, `OR`, `ORDER BY`, `DESC`, `ASC`, `LIMIT`

**Complétez vos réponses dans le fichier `EXERCICES.sql`**

#### Exercice 1.1 - Afficher toute la table
Écrire une requête pour afficher **tous** les jeux de la table.

#### Exercice 1.2 - Filtrer par possesseur
Afficher tous les jeux appartenant à **Florent**.

#### Exercice 1.3 - Filtrer par nombre de joueurs
Afficher tous les jeux qui se jouent à **plus de 3 joueurs**.

#### Exercice 1.4 - Conditions multiples
Afficher les jeux de **Florent** dont le prix est **inférieur à 15 euros**.

#### Exercice 1.5 - Sélection de colonnes et tri
Afficher **uniquement** les colonnes `nom` et `prix` des jeux de Florent, triés par prix **décroissant**.

#### Exercice 1.6 - Limiter les résultats
Reprendre la requête précédente mais afficher uniquement les **5 premiers** résultats.

#### Exercice 1.7 - Tri alphabétique
Afficher l'`ID` et le `possesseur` des jeux qui valent **exactement 10 euros**, triés par **ordre alphabétique** des possesseurs.


---

### Partie 2 : Ajout de données avec INSERT INTO

**Complétez vos réponses dans le fichier `EXERCICES.sql`**

**Syntaxe** :
INSERT INTO nom_table (colonne1, colonne2, ...) 
VALUES (valeur1, valeur2, ...);

⚠️ **Note** : Pour la colonne `ID`, mettre une chaîne vide `''` (MySQL l'auto-incrémentera).

#### Exercice 2.1 - Ajouter un jeu pour Florent
Ajouter le jeu **'jRostandFighting'** :
- Possesseur : `Florent`
- Console : `Xbox`
- Prix : `10` euros
- Nombre de joueurs : `2`
- Commentaire : `interdiction de se battre...`


#### Exercice 2.2 - Ajouter un jeu pour vous
Ajouter le même jeu **'jRostandFighting'** mais pour **vous-même** (remplacez par votre nom).


#### Exercice 2.3 - Ajouter un autre jeu
Ajouter le jeu **'Battlefield 1942'** :
- Possesseur : `Patrick`
- Console : `PC`
- Prix : `45` euros
- Nombre de joueurs : `50`
- Commentaire : `2nde guerre mondiale`


---

### Partie 3 : Modification avec UPDATE

**Complétez vos réponses dans le fichier `EXERCICES.sql`**

**Syntaxe** :
UPDATE nom_table 
SET colonne1 = valeur1, colonne2 = valeur2 
WHERE condition;

⚠️ **Attention** : Ne jamais oublier le `WHERE` sinon TOUTES les lignes seront modifiées !

#### Exercice 3.1 - Modifier votre jeu
Modifier **votre** jeu 'jRostandFighting' :
- Nombre de joueurs : `18`
- Commentaire : `réservé aux BTS SNIR`


#### Exercice 3.2 - Modifier le jeu de Patrick
Modifier le jeu **'Battlefield 1942'** de Patrick :
- Prix : `10` euros
- Nombre de joueurs : `32`


---

### Partie 4 : Suppression avec DELETE

**Complétez vos réponses dans le fichier `EXERCICES.sql`**

**Syntaxe** :
DELETE FROM nom_table WHERE condition;

⚠️ **Attention** : Sans `WHERE`, TOUTE la table sera vidée !

#### Exercice 4.1 - Supprimer votre jeu
Supprimer le jeu **'jRostandFighting'** qui vous appartient.


#### Exercice 4.2 - Supprimer le jeu de Florent
Supprimer le jeu **'jRostandFighting'** de Florent.


#### Exercice 4.3 - Supprimer tous les Battlefield de Patrick
Supprimer **tous** les jeux **'Battlefield 1942'** de Patrick.


---

### Partie 5 : Fonctions d'agrégation

**Complétez vos réponses dans le fichier `EXERCICES.sql`**

Les fonctions d'agrégation permettent de faire des calculs sur un ensemble de lignes.

#### Fonction MAX - Exercice 5.1
Trouver le **prix le plus élevé** d'un jeu dans la table.


**Résultat attendu** : `60`

#### Fonction MIN - Exercice 5.2
Trouver le **prix le moins élevé** d'un jeu.


**Résultat attendu** : `2`

#### Fonction SUM - Exercice 5.3
Calculer la **somme totale** des prix de tous les jeux.


**Résultat attendu** : environ `1441` euros

#### Exercice 5.4 - Moyenne sans AVG
Calculer le **prix moyen** des jeux **sans utiliser** la fonction `AVG()`.  
**Indice** : Utilisez `SUM()` et `COUNT()`.


**Résultat attendu** : environ `28.25` euros

#### Fonction COUNT - Exercice 5.5
Compter le **nombre total de jeux** dans la table.


**Résultat attendu** : `51` jeux

#### Exercice 5.6 - Compter les possesseurs uniques
Compter le nombre de **possesseurs différents** (sans doublons).  
**Indice** : Utilisez `DISTINCT`.


**Résultat attendu** : `7` personnes

#### Exercice 5.7 - Compter les jeux de Florent
Compter combien de jeux possède **Florent**.


#### Fonction AVG - Exercice 5.8
Calculer le **prix moyen** des jeux avec la fonction `AVG()`.


**Résultat attendu** : environ `28.25` euros

---

### Partie 6 : Regroupement avec GROUP BY

**Complétez vos réponses dans le fichier `EXERCICES.sql`**

`GROUP BY` permet de regrouper les lignes qui ont des valeurs identiques dans certaines colonnes.

#### Exemple donné
Récupérer le **prix moyen** des jeux **par console** :

SELECT console, AVG(prix) 
FROM jeux_video 
GROUP BY console;

#### Exercice 6.1 - Somme par possesseur
Calculer la **somme des prix** des jeux **par possesseur**.


#### Exercice 6.2 - Nombre de jeux par console
Compter le **nombre de jeux** pour chaque console.


---

### Bonus : Requêtes avancées

**Complétez vos réponses dans le fichier [EXERCICES.sql](exercices.sql)**

#### Bonus 1 - Top 3 des jeux les plus chers
Afficher le **nom** et le **prix** des **3 jeux les plus chers**.


#### Bonus 2 - Consoles les plus fournies
Afficher les consoles avec leur **nombre de jeux**, triées par nombre **décroissant**.


#### Bonus 3 - Gros dépensiers
Afficher les possesseurs qui ont dépensé **plus de 100 euros** au total.  
**Indice** : Utilisez `GROUP BY` + `HAVING`.

---

## 🌐 Application Flask (Bonus - Phase 2)

Une fois les exercices SQL terminés, vous pouvez explorer l'interface web.

### Accéder à l'application

Ouvrir votre navigateur : **http://localhost:5000**

### Fonctionnalités disponibles

- **Page d'accueil** : Liste de tous les jeux vidéo
- **Page statistiques** (`/stats`) : Statistiques globales (prix moyen, max, min, etc.)
- **Jeux par possesseur** : Cliquer sur un nom pour voir ses jeux

### Modifier le code Flask (optionnel)

Les fichiers Flask sont dans le dossier `flask-app/`. Vous pouvez les modifier avec VSCode :
- Les modifications sont automatiquement prises en compte (hot reload)
- Rafraîchir la page du navigateur pour voir les changements

---
---

## 🔗 Partie 7 : Les JOINTURES (Avancé)

### Concept des jointures

Une **jointure** permet de combiner les données de **plusieurs tables** en une seule requête, en reliant les lignes qui partagent des valeurs communes.

**Pourquoi utiliser des jointures ?**

Dans une base de données bien conçue, les informations sont réparties dans plusieurs tables pour éviter la redondance. Par exemple :
- Une table `clients` avec les informations des clients
- Une table `commandes` avec les achats effectués
- Pour afficher "Qui a commandé quoi ?", on doit **joindre** ces deux tables

**Types de jointures principales :**

- **INNER JOIN** : Retourne uniquement les lignes qui ont une correspondance dans les deux tables
- **LEFT JOIN** : Retourne toutes les lignes de la table de gauche, même sans correspondance
- **RIGHT JOIN** : Retourne toutes les lignes de la table de droite, même sans correspondance

### Exercices pratiques

📄 **Consultez le document [JOINTURE.PDF](JOINTURE.PDF)** fourni avec ce TP pour :
- Comprendre les jointures avec des schémas visuels
- Découvrir des exemples concrets
- Réaliser les exercices de jointure

Les exercices de jointure vous permettront de manipuler plusieurs tables simultanément et de comprendre comment structurer une base de données relationnelle efficacement.



## 🔧 Commandes Docker utiles

### Gestion de base

```bash
# Démarrer les services
docker-compose up -d

# Arrêter les services (données conservées)
docker-compose down

# Redémarrer les services
docker-compose restart

# Voir les logs en temps réel
docker-compose logs -f

# Voir uniquement les logs MySQL
docker-compose logs -f mysql
```

### Gestion des données

```bash
# Réinitialiser complètement (ATTENTION : supprime toutes vos modifications !)
docker-compose down -v
docker-compose up -d

# Exporter la base de données (sauvegarde)
docker exec jeux_mysql mysqldump -u root -proot jeux > backup.sql

# Importer une base de données
docker exec -i jeux_mysql mysql -u root -proot jeux < backup.sql
```

### Accéder aux conteneurs

```bash
# Se connecter au conteneur MySQL
docker exec -it jeux_mysql bash

# Une fois dans le conteneur, se connecter à MySQL
mysql -u student -pstudent jeux

# Sortir
exit
```

---

## 💾 Persistance des données

### Comment ça fonctionne ?

Vos modifications (INSERT, UPDATE, DELETE) sont **automatiquement sauvegardées** grâce au volume Docker `sql_mysql_data`.

```
docker-compose up -d     → Création du volume (première fois)
[Vous faites des INSERT] → Données écrites dans le volume
docker-compose down      → Conteneur supprimé, VOLUME CONSERVÉ
docker-compose up -d     → Nouveau conteneur, DONNÉES TOUJOURS LÀ ✅
```

### Réinitialiser la base de données

Pour revenir à l'état initial (juste les 50 jeux de départ) :

```bash
docker-compose down -v   # Supprime le volume
docker-compose up -d     # Recrée tout à partir de jeux_video.sql
```

---

## 🐛 Résolution de problèmes

### Le port 3306 est déjà utilisé

Si vous avez MySQL installé localement, il utilise déjà le port 3306.

**Solution** : Arrêter MySQL local

```bash
# Sur Linux
sudo systemctl stop mysql

# Sur macOS
brew services stop mysql

# Sur Windows
net stop MySQL
```

### Impossible de se connecter avec MySQL Workbench

1. Vérifier que les conteneurs sont démarrés : `docker-compose ps`
2. Vérifier les credentials :
   - Username : `student`
   - Password : `student`
3. Essayer avec l'utilisateur root :
   - Username : `root`
   - Password : `root`

### Les modifications ne sont pas sauvegardées

Vous avez probablement utilisé `docker-compose down -v` qui supprime les volumes.

**Solution** : Utiliser simplement `docker-compose down` (sans le `-v`).

### Flask ne démarre pas

```bash
# Voir les logs d'erreur
docker-compose logs flask

# Reconstruire l'image
docker-compose build flask
docker-compose up -d flask
```

---

## 📚 Ressources complémentaires

### Documentation officielle

- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Flask Documentation](https://flask.palletsprojects.com/)
- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

### Tutoriels SQL

- [W3Schools SQL Tutorial](https://www.w3schools.com/sql/)
- [SQLZoo](https://sqlzoo.net/)
- [SQL Teaching](https://www.sqlteaching.com/)

### Aide-mémoire

- [SQL Cheat Sheet](https://www.sqltutorial.org/sql-cheat-sheet/)
- [MySQL Cheat Sheet](https://devhints.io/mysql)

---

## 📊 Informations de connexion (récapitulatif)

### MySQL Workbench
- **Host** : `localhost`
- **Port** : `3306`
- **Username** : `student`
- **Password** : `student`
- **Database** : `jeux`

### Application Flask
- **URL** : http://localhost:5000

### Accès root MySQL (si nécessaire)
- **Username** : `root`
- **Password** : `root`

---

## ✅ Checklist de progression

- [ ] Environnement Docker démarré
- [ ] Connexion MySQL Workbench réussie
- [ ] Table `jeux_video` visible (50+ jeux)
- [ ] Exercices SELECT (1.1 à 1.7) ✓
- [ ] Exercices INSERT (2.1 à 2.3) ✓
- [ ] Exercices UPDATE (3.1 à 3.2) ✓
- [ ] Exercices DELETE (4.1 à 4.3) ✓
- [ ] Fonctions d'agrégation (5.1 à 5.8) ✓
- [ ] GROUP BY (6.1 à 6.2) ✓
- [ ] Bonus (optionnel) ✓
- [ ] Application Flask explorée (bonus)

---

**Bon TP ! 🎮**