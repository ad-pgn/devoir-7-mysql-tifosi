# Devoir MySQL – Base de données Tifosi

## Contexte

Le **Tifosi** est un restaurant de Street-Food italien qui souhaite disposer d'une base de données 
dynamique, hébergée en local, pour gérer ses focaccias, ingrédients, marques et boissons.

Ce projet a été réalisé dans le cadre de la formation Développeur Web (CEF), module 
"Gérer une base de données avec MySQL".

## Objectifs pédagogiques

- Recenser les informations du domaine étudié
- Organiser les données (modèle conceptuel → modèle physique)
- Construire l'organisation physique des données
- Mettre en œuvre les instructions de création, modification et suppression de base de données
- Exécuter des requêtes SQL de complexité variable

## Modèle physique de données (MPD)

Le modèle conceptuel de données (MCD) fourni par le client a été traduit en modèle physique 
avec les tables suivantes :

| Table | Rôle | Clés |
|---|---|---|
| `ingredient` | Entité simple | PK id_ingredient, UNIQUE(nom) |
| `marque` | Entité simple | PK id_marque, UNIQUE(nom) |
| `client` | Entité simple | PK id_client, UNIQUE(email) |
| `menu` | Entité simple | PK id_menu, UNIQUE(nom) |
| `boisson` | Liée à `marque` (1 boisson → 1 marque) | PK id_boisson, FK id_marque |
| `focaccia` | Liée à `menu` (1 focaccia → 1 menu) | PK id_focaccia, FK id_menu |
| `comprend` | Liaison focaccia ↔ ingrédient (avec quantité en grammes) | PK composite, FK×2 |
| `contient` | Liaison menu ↔ boisson | PK composite, FK×2 |
| `achete` | Historique des commandes client ↔ menu | PK id_achat (technique), FK×2 |

## Choix assumés

Le brief et les fichiers fournis ne détaillaient pas certaines données. Les choix suivants ont 
été faits pour respecter les contraintes du schéma tout en restant cohérents :

- **Menu** : aucune donnée de menu n'étant fournie, un menu unique `"Formule Tifosi"` a été créé, 
  auquel toutes les focaccias et boissons sont rattachées.
- **Clients et achats** : aucun fichier client n'étant fourni, 3 clients et 3 achats fictifs ont 
  été ajoutés à titre de démonstration, afin d'illustrer le fonctionnement complet du schéma 
  (non couverts par les 10 requêtes de test demandées).
- **Quantités des ingrédients** : le fichier `focaccia.xlsx` précise une quantité par défaut par 
  ingrédient (en grammes), avec des exceptions ponctuelles notées entre parenthèses (ex : 
  `champignon(80)`). Ces quantités réelles ont été reprises telles quelles dans la table `comprend`.

## Structure du projet

```
sql/
├── 01_creation_bdd_utilisateur.sql   → création de la BDD et de l'utilisateur dédié
├── 02_creation_schema.sql            → création des tables et contraintes
├── 03_insertion_donnees.sql          → peuplement avec les données de test
└── 04_requetes_verification.sql      → 10 requêtes de test avec résultats attendus/obtenus

data/
└── focaccia.xlsx, ingredient.xlsx, boisson.xlsx, marque.xlsx (données sources fournies)
```

## Installation / Exécution

1. Avoir un serveur MySQL installé en local (MySQL Server / XAMPP)
2. Exécuter les scripts dans l'ordre, via MySQL Workbench ou en ligne de commande :

```bash
mysql -u root -p < sql/01_creation_bdd_utilisateur.sql
mysql -u tifosi -p tifosi < sql/02_creation_schema.sql
mysql -u tifosi -p tifosi < sql/03_insertion_donnees.sql
mysql -u tifosi -p tifosi < sql/04_requetes_verification.sql
```

## Résultats des requêtes de vérification

Les 10 requêtes demandées par le brief ont été exécutées et vérifiées : aucun écart n'a été constaté entre les résultats attendus et les résultats obtenus. 
Le détail de chaque requête (but, code SQL, résultat attendu/obtenu) est disponible dans `sql/04_requetes_verification.sql`.

## Auteur

Projet réalisé par AD dans le cadre de la formation CEF.