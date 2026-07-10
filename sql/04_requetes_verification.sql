-- =====================================================================
-- Script : 04_requetes_verification.sql
-- Objet  : 10 requêtes de vérification demandées par le brief, avec
--          pour chacune : son but, le résultat attendu, et une zone
--          "résultat obtenu" à compléter après exécution dans
--          MySQL Workbench.
-- Auteur : AD
-- Pré-requis : la base doit être créée et peuplée (scripts 01 à 03)
-- =====================================================================

USE tifosi;

-- =====================================================================
-- Requête 1 : Afficher la liste des noms des focaccias par ordre
--             alphabétique croissant
-- =====================================================================
-- Résultat attendu :
-- Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia,
-- Paysanne, Raclaccia, Tradizione
--
-- Résultat obtenu : Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia,
-- Paysanne, Raclaccia, Tradizione
-- Écarts constatés : Aucun écart constaté.
SELECT nom
FROM focaccia
ORDER BY nom ASC;


-- =====================================================================
-- Requête 2 : Afficher le nombre total d'ingrédients
-- =====================================================================
-- Résultat attendu : 25
--
-- Résultat obtenu : 25
-- Écarts constatés : Aucun écart constaté.
SELECT COUNT(*) AS nombre_total_ingredients
FROM ingredient;


-- =====================================================================
-- Requête 3 : Afficher le prix moyen des focaccias
-- =====================================================================
-- Résultat attendu : 10.38 (environ)
--
-- Résultat obtenu : 10.38
-- Écarts constatés : Aucun écart constaté.
SELECT ROUND(AVG(prix), 2) AS prix_moyen
FROM focaccia;


-- =====================================================================
-- Requête 4 : Afficher la liste des boissons avec leur marque,
--             triée par nom de boisson
-- =====================================================================
-- Résultat attendu : les 12 boissons associées à leur marque
-- (Coca-cola, Pepsico, Monster, Cristalline), triées alphabétiquement
-- par nom de boisson.
--
-- Résultat obtenu :
-- Capri-sun                 → Coca-cola
-- Coca-cola original        → Coca-cola
-- Coca-cola zéro            → Coca-cola
-- Eau de source             → Cristalline
-- Fanta citron              → Coca-cola
-- Fanta orange              → Coca-cola
-- Lipton Peach              → Pepsico
-- Lipton zéro citron        → Pepsico
-- Monster energy ultra blue → Monster
-- Monster energy ultra gold → Monster
-- Pepsi                     → Pepsico
-- Pepsi Max Zéro            → Pepsico
-- Écarts constatés : Aucun écart constaté.
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;


-- =====================================================================
-- Requête 5 : Afficher la liste des ingrédients pour une Raclaccia
-- =====================================================================
-- Résultat attendu :
-- Ail, Base Tomate, Champignon, Cresson, Parmesan, Poivre, Raclette
--
-- Résultat obtenu : Ail, Base Tomate, Champignon, Cresson, Parmesan,
-- Poivre, Raclette
-- Écarts constatés : Aucun écart constaté.
SELECT i.nom AS ingredient
FROM comprend cp
JOIN ingredient i ON cp.id_ingredient = i.id_ingredient
JOIN focaccia f ON cp.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia';


-- =====================================================================
-- Requête 6 : Afficher le nom et le nombre d'ingrédients pour
--             chaque focaccia
-- =====================================================================
-- Résultat attendu :
-- Américaine: 8, Emmentalaccia: 7, Gorgonzollaccia: 8, Hawaienne: 9,
-- Mozaccia: 10, Paysanne: 12, Raclaccia: 7, Tradizione: 9
--
-- Résultat obtenu :
-- Américaine      → 8
-- Emmentalaccia   → 7
-- Gorgonzollaccia → 8
-- Hawaienne       → 9
-- Mozaccia        → 10
-- Paysanne        → 12
-- Raclaccia       → 7
-- Tradizione      → 9
-- Écarts constatés : Aucun écart constaté.
SELECT f.nom AS focaccia, COUNT(*) AS nombre_ingredients
FROM comprend cp
JOIN focaccia f ON cp.id_focaccia = f.id_focaccia
GROUP BY f.nom
ORDER BY f.nom ASC;


-- =====================================================================
-- Requête 7 : Afficher le nom de la focaccia qui a le plus
--             d'ingrédients
-- =====================================================================
-- Résultat attendu : Paysanne (12 ingrédients)
--
-- Résultat obtenu :
-- Paysanne → 12
-- Écarts constatés : Aucun écart constaté.
SELECT f.nom AS focaccia, COUNT(*) AS nombre_ingredients
FROM comprend cp
JOIN focaccia f ON cp.id_focaccia = f.id_focaccia
GROUP BY f.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;


-- =====================================================================
-- Requête 8 : Afficher la liste des focaccias qui contiennent de l'ail
-- =====================================================================
-- Résultat attendu :
-- Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne
--
-- Résultat obtenu : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne
-- Écarts constatés : Aucun écart constaté.
SELECT DISTINCT f.nom AS focaccia
FROM comprend cp
JOIN focaccia f ON cp.id_focaccia = f.id_focaccia
JOIN ingredient i ON cp.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';


-- =====================================================================
-- Requête 9 : Afficher la liste des ingrédients inutilisés
-- =====================================================================
-- Résultat attendu :
-- Salami, Tomate cerise
--
-- Résultat obtenu : Salami, Tomate cerise
-- Écarts constatés : Aucun écart constaté.
SELECT nom
FROM ingredient
WHERE id_ingredient NOT IN (
    SELECT DISTINCT id_ingredient FROM comprend
);


-- =====================================================================
-- Requête 10 : Afficher la liste des focaccias qui n'ont pas
--              de champignons
-- =====================================================================
-- Résultat attendu :
-- Hawaienne, Américaine
--
-- Résultat obtenu : Hawaienne, Américaine
-- Écarts constatés : Aucun écart constaté.
SELECT nom
FROM focaccia
WHERE id_focaccia NOT IN (
    SELECT cp.id_focaccia
    FROM comprend cp
    JOIN ingredient i ON cp.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
);