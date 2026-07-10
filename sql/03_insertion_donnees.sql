-- =====================================================================
-- Script : 03_insertion_donnees.sql
-- Objet  : Insertion des données de test dans la base "tifosi"
--          à partir des fichiers focaccia.xlsx, ingredient.xlsx,
--          boisson.xlsx et marque.xlsx.
-- Auteur : AD
-- Pré-requis : le schéma doit être créé (voir 02_creation_schema.sql)
-- =====================================================================

USE tifosi;

-- ---------------------------------------------------------------------
-- 1. INGREDIENT (source : ingredient.xlsx)
-- ---------------------------------------------------------------------
INSERT INTO ingredient (nom) VALUES
('Ail'), ('Ananas'), ('Artichaut'), ('Bacon'), ('Base Tomate'),
('Base crème'), ('Champignon'), ('Chevre'), ('Cresson'), ('Emmental'),
('Gorgonzola'), ('Jambon cuit'), ('Jambon fumé'), ('Oeuf'), ('Oignon'),
('Olive noire'), ('Olive verte'), ('Parmesan'), ('Piment'), ('Poivre'),
('Pomme de terre'), ('Raclette'), ('Salami'), ('Tomate cerise'), ('Mozarella');

-- ---------------------------------------------------------------------
-- 2. MARQUE (source : marque.xlsx)
-- ---------------------------------------------------------------------
INSERT INTO marque (nom) VALUES
('Coca-cola'), ('Cristalline'), ('Monster'), ('Pepsico');

-- ---------------------------------------------------------------------
-- 3. BOISSON (source : boisson.xlsx)
-- La marque est retrouvée par son nom via une sous-requête, car le
-- fichier source référence la marque par nom et non par identifiant.
-- ---------------------------------------------------------------------
INSERT INTO boisson (nom, id_marque) VALUES
('Coca-cola zéro', (SELECT id_marque FROM marque WHERE nom = 'Coca-cola')),
('Coca-cola original', (SELECT id_marque FROM marque WHERE nom = 'Coca-cola')),
('Fanta citron', (SELECT id_marque FROM marque WHERE nom = 'Coca-cola')),
('Fanta orange', (SELECT id_marque FROM marque WHERE nom = 'Coca-cola')),
('Capri-sun', (SELECT id_marque FROM marque WHERE nom = 'Coca-cola')),
('Pepsi', (SELECT id_marque FROM marque WHERE nom = 'Pepsico')),
('Pepsi Max Zéro', (SELECT id_marque FROM marque WHERE nom = 'Pepsico')),
('Lipton zéro citron', (SELECT id_marque FROM marque WHERE nom = 'Pepsico')),
('Lipton Peach', (SELECT id_marque FROM marque WHERE nom = 'Pepsico')),
('Monster energy ultra gold', (SELECT id_marque FROM marque WHERE nom = 'Monster')),
('Monster energy ultra blue', (SELECT id_marque FROM marque WHERE nom = 'Monster')),
('Eau de source', (SELECT id_marque FROM marque WHERE nom = 'Cristalline'));

-- ---------------------------------------------------------------------
-- 4. MENU
-- Le brief et les fichiers fournis ne détaillent pas explicitement de
-- menus : on crée un menu unique "Formule Tifosi" auquel toutes les
-- focaccias sont rattachées, afin de respecter la contrainte du MCD
-- (chaque focaccia doit appartenir à un menu).
-- ---------------------------------------------------------------------
INSERT INTO menu (nom, prix) VALUES
('Formule Tifosi', 15.90);

-- ---------------------------------------------------------------------
-- 5. FOCACCIA (source : focaccia.xlsx)
-- ---------------------------------------------------------------------
INSERT INTO focaccia (nom, prix, id_menu) VALUES
('Mozaccia', 9.80, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Gorgonzollaccia', 10.80, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Raclaccia', 8.90, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Emmentalaccia', 9.80, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Tradizione', 8.90, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Hawaienne', 11.20, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Américaine', 10.80, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi')),
('Paysanne', 12.80, (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi'));

-- ---------------------------------------------------------------------
-- 6. COMPREND (focaccia <-> ingredient, avec quantité en grammes)
-- Quantités reprises depuis la colonne "ingrédients" de focaccia.xlsx :
-- valeur par défaut du tableau en bas de fichier, sauf exception notée
-- entre parenthèses dans la liste (ex : "champignon(80)").
-- ---------------------------------------------------------------------
INSERT INTO comprend (id_focaccia, id_ingredient, quantite) VALUES
-- Mozaccia
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base Tomate'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Mozarella'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Jambon fumé'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Ail'), 2),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Artichaut'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Champignon'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Mozaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive noire'), 20),

-- Gorgonzollaccia
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base Tomate'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Gorgonzola'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Ail'), 2),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Champignon'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Gorgonzollaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive noire'), 20),

-- Raclaccia
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base Tomate'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Raclette'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Ail'), 2),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Champignon'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Raclaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),

-- Emmentalaccia
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base crème'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Emmental'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Champignon'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Emmentalaccia'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Oignon'), 20),

-- Tradizione (avec exceptions : champignon 80g, olive noire 10g, olive verte 10g)
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base Tomate'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Mozarella'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Jambon cuit'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Champignon'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive noire'), 10),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Tradizione'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive verte'), 10),

-- Hawaienne
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base Tomate'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Mozarella'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Bacon'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Ananas'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Piment'), 2),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Hawaienne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive noire'), 20),

-- Américaine (avec exception : pomme de terre 40g)
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base Tomate'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Mozarella'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Bacon'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Pomme de terre'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Américaine'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive noire'), 20),

-- Paysanne
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Base crème'), 200),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Chevre'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Cresson'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Pomme de terre'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Jambon fumé'), 80),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Ail'), 2),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Artichaut'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Champignon'), 40),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Parmesan'), 50),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Poivre'), 1),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Olive noire'), 20),
((SELECT id_focaccia FROM focaccia WHERE nom = 'Paysanne'), (SELECT id_ingredient FROM ingredient WHERE nom = 'Oeuf'), 50);

-- ---------------------------------------------------------------------
-- 7. CONTIENT (menu <-> boisson)
-- Le brief ne précise pas quelles boissons appartiennent à quel menu :
-- on associe ici toutes les boissons au menu unique "Formule Tifosi".
-- ---------------------------------------------------------------------
INSERT INTO contient (id_menu, id_boisson)
SELECT (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi'), id_boisson
FROM boisson;

-- ---------------------------------------------------------------------
-- 8. CLIENT et ACHETE
-- Aucun fichier de clients n'a été fourni par le brief : quelques
-- clients et achats fictifs sont insérés à titre de jeu de données de
-- démonstration, pour illustrer le fonctionnement complet du schéma.
-- ---------------------------------------------------------------------
INSERT INTO client (nom, email, code_postal) VALUES
('Dupont Marie', 'marie.dupont@example.com', 75001),
('Martin Lucas', 'lucas.martin@example.com', 69002),
('Bernard Julie', 'julie.bernard@example.com', 13001);

INSERT INTO achete (id_client, id_menu, date_achat) VALUES
((SELECT id_client FROM client WHERE email = 'marie.dupont@example.com'), (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi'), '2026-06-01'),
((SELECT id_client FROM client WHERE email = 'lucas.martin@example.com'), (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi'), '2026-06-03'),
((SELECT id_client FROM client WHERE email = 'julie.bernard@example.com'), (SELECT id_menu FROM menu WHERE nom = 'Formule Tifosi'), '2026-06-05');