-- =====================================================================
-- Script : 01_creation_bdd_utilisateur.sql
-- Objet  : Création de la base de données "tifosi" et de l'utilisateur
--          dédié à son administration.
-- Auteur : AD
-- =====================================================================

-- Suppression préalable si le script est rejoué (pratique pour les tests
-- en développement ; à retirer/adapter en production).
DROP DATABASE IF EXISTS tifosi;

-- Création de la base de données avec un encodage UTF-8 complet
-- (utf8mb4 gère les accents français ainsi que les emojis/caractères
-- spéciaux, contrairement à l'ancien utf8 de MySQL).
CREATE DATABASE tifosi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Suppression préalable de l'utilisateur si déjà existant (rejouabilité).
DROP USER IF EXISTS 'tifosi'@'localhost';

-- Création de l'utilisateur applicatif "tifosi".
-- Le mot de passe ci-dessous est un exemple : à remplacer par un mot de
-- passe fort et à ne jamais committer en clair sur un dépôt public réel.
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'TifosiSQL!';

-- Attribution des droits nécessaires à l'administration de la base
-- "tifosi" uniquement (principe du moindre privilège : pas de droits
-- globaux, pas d'accès aux autres bases du serveur).
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';

-- Application immédiate des privilèges.
FLUSH PRIVILEGES;