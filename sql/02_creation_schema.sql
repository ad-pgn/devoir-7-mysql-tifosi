-- =====================================================================
-- Script : 02_creation_schema.sql
-- Objet  : Création du schéma de la base de données "tifosi"
--          (tables, clés primaires, clés étrangères, contraintes).
-- Auteur : AD
-- Pré-requis : la base "tifosi" doit exister (voir 01_creation_bdd_utilisateur.sql)
-- =====================================================================

USE tifosi;

-- On désactive temporairement les contraintes de clé étrangère pour
-- pouvoir supprimer les tables dans n'importe quel ordre si le script
-- est rejoué (utile en développement).
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS comprend;
DROP TABLE IF EXISTS contient;
DROP TABLE IF EXISTS achete;
DROP TABLE IF EXISTS focaccia;
DROP TABLE IF EXISTS boisson;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS ingredient;
DROP TABLE IF EXISTS marque;

SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------
-- Table : ingredient
-- ---------------------------------------------------------------------
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT,
    nom           VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_ingredient),
    UNIQUE (nom)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : marque
-- ---------------------------------------------------------------------
CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT,
    nom       VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_marque),
    UNIQUE (nom)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : client
-- ---------------------------------------------------------------------
CREATE TABLE client (
    id_client   INT AUTO_INCREMENT,
    nom         VARCHAR(50) NOT NULL,
    email       VARCHAR(150) NOT NULL,
    code_postal INT NOT NULL,
    PRIMARY KEY (id_client),
    UNIQUE (email)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : menu
-- ---------------------------------------------------------------------
CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT,
    nom     VARCHAR(50) NOT NULL,
    prix    DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_menu),
    UNIQUE (nom),
    CONSTRAINT chk_menu_prix CHECK (prix >= 0)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : boisson
-- Chaque boisson appartient à une seule marque (relation 1,1 côté boisson).
-- ---------------------------------------------------------------------
CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT,
    nom        VARCHAR(50) NOT NULL,
    id_marque  INT NOT NULL,
    PRIMARY KEY (id_boisson),
    UNIQUE (nom),
    CONSTRAINT fk_boisson_marque
        FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : focaccia
-- Chaque focaccia appartient à un seul menu (relation 1,1 côté focaccia).
-- ---------------------------------------------------------------------
CREATE TABLE focaccia (
    id_focaccia INT AUTO_INCREMENT,
    nom         VARCHAR(50) NOT NULL,
    prix        DECIMAL(5,2) NOT NULL,
    id_menu     INT NOT NULL,
    PRIMARY KEY (id_focaccia),
    UNIQUE (nom),
    CONSTRAINT chk_focaccia_prix CHECK (prix >= 0),
    CONSTRAINT fk_focaccia_menu
        FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : comprend
-- Table de liaison (n,n) entre focaccia et ingredient, portant la quantité.
-- ---------------------------------------------------------------------
CREATE TABLE comprend (
    id_focaccia   INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite      INT NOT NULL,
    PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT chk_comprend_quantite CHECK (quantite > 0),
    CONSTRAINT fk_comprend_focaccia
        FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_comprend_ingredient
        FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : contient
-- Table de liaison (n,n) entre menu et boisson.
-- ---------------------------------------------------------------------
CREATE TABLE contient (
    id_menu    INT NOT NULL,
    id_boisson INT NOT NULL,
    PRIMARY KEY (id_menu, id_boisson),
    CONSTRAINT fk_contient_menu
        FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_contient_boisson
        FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table : achete
-- Historique des commandes (n,n) entre client et menu, avec une date
-- et une clé technique auto-incrémentée (plus robuste qu'une clé
-- composite, permet plusieurs achats identiques à des dates différentes
-- voire le même jour).
-- ---------------------------------------------------------------------
CREATE TABLE achete (
    id_achat   INT AUTO_INCREMENT,
    id_client  INT NOT NULL,
    id_menu    INT NOT NULL,
    date_achat DATE NOT NULL,
    PRIMARY KEY (id_achat),
    CONSTRAINT fk_achete_client
        FOREIGN KEY (id_client) REFERENCES client(id_client)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_achete_menu
        FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;