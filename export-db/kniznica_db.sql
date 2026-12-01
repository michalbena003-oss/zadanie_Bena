-- MySQL database export: kniznica_db
-- Generated locally from the configured MySQL connection.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
CREATE DATABASE IF NOT EXISTS `kniznica_db`;
USE `kniznica_db`;

CREATE TABLE `knihy` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nazov` text NOT NULL,
  `autor` text NOT NULL,
  `rok` int(11) NOT NULL,
  `cena` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pocet_kusov` int(11) NOT NULL DEFAULT 3,
  `kategoria` varchar(50) NOT NULL DEFAULT 'Beletria',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `knihy` (`id`, `nazov`, `autor`, `rok`, `cena`, `pocet_kusov`, `kategoria`) VALUES (1, 'Červená karkulka', 'Dobšinský', 1999, '17.52', 4, 'Fantasy');
INSERT INTO `knihy` (`id`, `nazov`, `autor`, `rok`, `cena`, `pocet_kusov`, `kategoria`) VALUES (3, 'Pán prsteňov I.', 'J.R.R. Tolkien', 2012, '24.73', 2, 'Sci-Fi');
INSERT INTO `knihy` (`id`, `nazov`, `autor`, `rok`, `cena`, `pocet_kusov`, `kategoria`) VALUES (8, 'Posledná šanca', 'Andy Weir', 2026, '30.00', 2, 'Sci-Fi');

SET FOREIGN_KEY_CHECKS=1;
