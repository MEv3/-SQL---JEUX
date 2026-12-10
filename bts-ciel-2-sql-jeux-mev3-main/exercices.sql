-- ============================================================================
-- TP1 - EXERCICES SQL - Fichier de réponses
-- ============================================================================
-- NOM : __________________________
-- PRÉNOM : _______________________
-- DATE : _________________________
--
-- INSTRUCTIONS :
-- 1. Complétez chaque exercice en remplaçant "-- VOTRE RÉPONSE ICI"
-- 2. Testez vos requêtes dans MySQL Workbench avant de les copier ici
-- 3. Sauvegardez ce fichier régulièrement
-- 4. Une fois terminé : git add, git commit, git push sur votre repo
-- ============================================================================

-- ============================================================================
-- PARTIE 1 : RECHERCHE AVEC SELECT
-- ============================================================================

-- Exercice 1.1 - Afficher toute la table
-- VOTRE RÉPONSE ICI


-- Exercice 1.2 - Filtrer par possesseur (tous les jeux de Florent)
-- VOTRE RÉPONSE ICI


-- Exercice 1.3 - Filtrer par nombre de joueurs (jeux à plus de 3 joueurs)
-- VOTRE RÉPONSE ICI


-- Exercice 1.4 - Conditions multiples (jeux de Florent < 15 euros)
-- VOTRE RÉPONSE ICI


-- Exercice 1.5 - Sélection de colonnes et tri (nom et prix de Florent, tri décroissant)
-- VOTRE RÉPONSE ICI


-- Exercice 1.6 - Limiter les résultats (5 premiers résultats de l'exercice 1.5)
-- VOTRE RÉPONSE ICI


-- Exercice 1.7 - Tri alphabétique (ID et possesseur des jeux à 10 euros, tri alphabétique)
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- PARTIE 2 : AJOUT DE DONNÉES AVEC INSERT INTO
-- ============================================================================

-- Exercice 2.1 - Ajouter 'jRostandFighting' pour Florent (Xbox, 10€, 2 joueurs)
-- VOTRE RÉPONSE ICI


-- Exercice 2.2 - Ajouter 'jRostandFighting' pour vous-même (remplacez par votre nom)
-- VOTRE RÉPONSE ICI


-- Exercice 2.3 - Ajouter 'Battlefield 1942' pour Patrick (PC, 45€, 50 joueurs)
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- PARTIE 3 : MODIFICATION AVEC UPDATE
-- ============================================================================

-- Exercice 3.1 - Modifier VOTRE jeu (18 joueurs, commentaire "réservé aux BTS SNIR")
-- VOTRE RÉPONSE ICI


-- Exercice 3.2 - Modifier 'Battlefield 1942' de Patrick (prix 10€, 32 joueurs)
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- PARTIE 4 : SUPPRESSION AVEC DELETE
-- ============================================================================

-- Exercice 4.1 - Supprimer VOTRE jeu 'jRostandFighting'
-- VOTRE RÉPONSE ICI


-- Exercice 4.2 - Supprimer le jeu 'jRostandFighting' de Florent
-- VOTRE RÉPONSE ICI


-- Exercice 4.3 - Supprimer tous les 'Battlefield 1942' de Patrick
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- PARTIE 5 : FONCTIONS D'AGRÉGATION
-- ============================================================================

-- Exercice 5.1 - MAX : Prix le plus élevé (résultat attendu : 60)
-- VOTRE RÉPONSE ICI


-- Exercice 5.2 - MIN : Prix le moins élevé (résultat attendu : 2)
-- VOTRE RÉPONSE ICI


-- Exercice 5.3 - SUM : Somme totale des prix (résultat attendu : ~1441)
-- VOTRE RÉPONSE ICI


-- Exercice 5.4 - Moyenne SANS AVG (utilisez SUM et COUNT) (résultat attendu : ~28.25)
-- VOTRE RÉPONSE ICI


-- Exercice 5.5 - COUNT : Nombre total de jeux (résultat attendu : 51)
-- VOTRE RÉPONSE ICI


-- Exercice 5.6 - COUNT DISTINCT : Nombre de possesseurs différents (résultat attendu : 7)
-- VOTRE RÉPONSE ICI


-- Exercice 5.7 - COUNT avec WHERE : Nombre de jeux de Florent
-- VOTRE RÉPONSE ICI


-- Exercice 5.8 - AVG : Prix moyen avec la fonction AVG (résultat attendu : ~28.25)
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- PARTIE 6 : REGROUPEMENT AVEC GROUP BY
-- ============================================================================

-- Exercice 6.1 - Somme des prix par possesseur
-- VOTRE RÉPONSE ICI


-- Exercice 6.2 - Nombre de jeux par console
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- BONUS : REQUÊTES AVANCÉES
-- ============================================================================

-- Bonus 1 - Top 3 des jeux les plus chers (nom et prix)
-- VOTRE RÉPONSE ICI


-- Bonus 2 - Consoles les plus fournies (console, nombre de jeux, tri décroissant)
-- VOTRE RÉPONSE ICI


-- Bonus 3 - Gros dépensiers (possesseurs ayant dépensé > 100€, utilisez HAVING)
-- VOTRE RÉPONSE ICI


-- ============================================================================
-- FIN DES EXERCICES
-- ============================================================================
-- N'oubliez pas de :
-- 1. Tester toutes vos requêtes dans MySQL Workbench
-- 2. Vérifier les résultats attendus
-- 3. Sauvegarder ce fichier
-- 4. Faire : git add EXERCICES.sql
-- 5. Faire : git commit -m "Complétion des exercices SQL"
-- 6. Faire : git push
-- ============================================================================