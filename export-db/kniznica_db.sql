-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hostiteľ: 127.0.0.1
-- Čas generovania: Po 07.Dec 2026, 10:10
-- Verzia serveru: 10.11.16-MariaDB
-- Verzia PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databáza: `kniznica_db`
--

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `knihy`
--

CREATE TABLE `knihy` (
  `id` int(11) NOT NULL,
  `nazov` text NOT NULL,
  `autor` text NOT NULL,
  `rok` int(11) NOT NULL,
  `cena` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pocet_kusov` int(11) NOT NULL DEFAULT 3,
  `kategoria` varchar(50) NOT NULL DEFAULT 'Beletria'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Sťahujem dáta pre tabuľku `knihy`
--

INSERT INTO `knihy` (`id`, `nazov`, `autor`, `rok`, `cena`, `pocet_kusov`, `kategoria`) VALUES
(1, 'Červená karkulka', 'Dobšinský', 1999, 17.52, 4, 'Fantasy'),
(3, 'Pán prsteňov I.', 'J.R.R. Tolkien', 2012, 24.73, 2, 'Sci-Fi'),
(8, 'Posledná šanca', 'Andy Weir', 2026, 30.00, 2, 'Sci-Fi');

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `pouzivatelia`
--

CREATE TABLE `pouzivatelia` (
  `id` int(11) NOT NULL,
  `meno` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `heslo_hash` varchar(255) NOT NULL,
  `vytvoreny` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Sťahujem dáta pre tabuľku `pouzivatelia`
--

INSERT INTO `pouzivatelia` (`id`, `meno`, `email`, `heslo_hash`, `vytvoreny`) VALUES
(1, 'Michal Bena', 'majklben@gmail.com', '$2b$10$p7K4nULSEoMGpvevBffQXOKE10KAkhI5RYcsZRWOUXOjPM6Bd9QAS', '2026-11-23 15:02:24'),
(2, 'Janko Hrasko', 'jankohrasko@gmail.com', '$2b$10$b.VZ.adZDvQXKkNcBF56f.SBWzRO4zJ/AYZ4aMOC5OxOTy.LysrhW', '2026-11-26 19:59:10'),
(3, 'Ivan Fekete', 'fekete@gmail.com', '$2b$10$7dft4TnAuvP7gZqMzRjydeEWvqCZn9Hh4Akp2vDeEniLvNQTVndCi', '2026-11-26 19:59:33');

-- --------------------------------------------------------

--
-- Štruktúra tabuľky pre tabuľku `vypozicky`
--

CREATE TABLE `vypozicky` (
  `id` int(11) NOT NULL,
  `pouzivatel_id` int(11) NOT NULL,
  `kniha_id` int(11) NOT NULL,
  `datum_vypozicky` date NOT NULL,
  `vratena` tinyint(1) NOT NULL DEFAULT 0,
  `poznamka` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Sťahujem dáta pre tabuľku `vypozicky`
--

INSERT INTO `vypozicky` (`id`, `pouzivatel_id`, `kniha_id`, `datum_vypozicky`, `vratena`, `poznamka`) VALUES
(1, 1, 1, '2026-11-10', 0, 'Predlzena vypozicka'),
(2, 1, 2, '2026-11-15', 1, NULL),
(3, 1, 3, '2026-11-22', 0, 'Poskodeny obal');

--
-- Kľúče pre exportované tabuľky
--

--
-- Indexy pre tabuľku `knihy`
--
ALTER TABLE `knihy`
  ADD PRIMARY KEY (`id`);

--
-- Indexy pre tabuľku `pouzivatelia`
--
ALTER TABLE `pouzivatelia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexy pre tabuľku `vypozicky`
--
ALTER TABLE `vypozicky`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pre exportované tabuľky
--

--
-- AUTO_INCREMENT pre tabuľku `knihy`
--
ALTER TABLE `knihy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pre tabuľku `pouzivatelia`
--
ALTER TABLE `pouzivatelia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pre tabuľku `vypozicky`
--
ALTER TABLE `vypozicky`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
