-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 25 sep. 2025 à 19:59
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `site`
--

-- --------------------------------------------------------

--
-- Structure de la table `lecteurs`
--

CREATE TABLE `lecteurs` (
  `id` int(11) NOT NULL COMMENT 'Identifiant unique du lecteur',
  `nom` varchar(100) NOT NULL COMMENT 'Nom du lecteur',
  `prenom` varchar(100) NOT NULL COMMENT 'Prénom du lecteur',
  `email` varchar(100) NOT NULL COMMENT 'Adresse e-mail du lecteur'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `liste_lecture`
--

CREATE TABLE `liste_lecture` (
  `id_livre` int(11) NOT NULL COMMENT 'Identifiant du livre lié à cette',
  `id_lecteu` int(11) NOT NULL COMMENT 'Identifiant du lecteur lié à cette',
  `date_emprunt` date NOT NULL COMMENT 'Date d''emprunt du livre',
  `date_retour` date NOT NULL COMMENT 'Date de retour du livre'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `livres`
--

CREATE TABLE `livres` (
  `id` int(11) NOT NULL COMMENT 'Identifiant unique du livre',
  `titre` varchar(100) NOT NULL COMMENT 'Titre du livre',
  `auteur` varchar(100) NOT NULL COMMENT 'Auteur du livre',
  `description` text NOT NULL COMMENT 'Description du livre',
  `maison_edition` varchar(100) NOT NULL COMMENT 'Maison d''édition du livre',
  `nombre_exemplaire` int(11) NOT NULL COMMENT 'Nombre d''exemplaires'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `livres`
--

INSERT INTO `livres` (`id`, `titre`, `auteur`, `description`, `maison_edition`, `nombre_exemplaire`) VALUES
(1, 'Vingt mille lieuses sous les mers', 'Jules Verne', 'Le professeur Aronnax, son domestique Conseil et le harponneur Ned Land sont faits prisonniers à bord du Nautilus, un sous-marin révolutionnaire dirigé par le mystérieux capitaine Nemo. Ensemble, ils découvrent les merveilles des océans', 'Pierre-Jules Hetzel (édition originale)', 25);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `lecteurs`
--
ALTER TABLE `lecteurs`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `livres`
--
ALTER TABLE `livres`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `lecteurs`
--
ALTER TABLE `lecteurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Identifiant unique du lecteur';

--
-- AUTO_INCREMENT pour la table `livres`
--
ALTER TABLE `livres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'Identifiant unique du livre', AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
