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

## Modèle de données

Le modèle conceptuel de données (MCD) fourni par le client a été traduit en modèle physique 
avec les tables suivantes :

- `ingredient`, `marque`, `client`, `menu` : entités simples
- `boisson` : liée à `marque` (une boisson a une seule marque)
- `focaccia` : liée à `menu` (une focaccia appartient à un seul menu)
- `comprend` : table de liaison focaccia ↔ ingrédient (avec quantité)
- `contient` : table de liaison menu ↔ boisson
- `achete` : table de liaison client ↔ menu (historique des commandes, avec date)

## Structure du projet

sql/

├── 01_creation_bdd_utilisateur.sql   → création de la BDD et de l'utilisateur dédié

├── 02_creation_schema.sql            → création des tables et contraintes

├── 03_insertion_donnees.sql          → peuplement avec les données de test

└── 04_requetes_verification.sql      → requêtes de test avec commentaires
data/

└── fichiers Excel fournis (données sources)

## Installation / Exécution

1. Avoir un serveur MySQL installé en local (MySQL Server / XAMPP)
2. Exécuter les scripts dans l'ordre, via MySQL Workbench ou en ligne de commande :

```bash
mysql -u root -p < sql/01_creation_bdd_utilisateur.sql
mysql -u tifosi -p tifosi < sql/02_creation_schema.sql
mysql -u tifosi -p tifosi < sql/03_insertion_donnees.sql
mysql -u tifosi -p tifosi < sql/04_requetes_verification.sql
```

## Auteur

Projet réalisé par AD dans le cadre de la formation CEF.