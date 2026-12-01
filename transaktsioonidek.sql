-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 01, 2026 kell 09:01 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `transaktsioonidek`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `UpdateAddress` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION ROLLBACK;

    START TRANSACTION;
        UPDATE MailingAddress
        SET City = 'LONDON12'
        WHERE AddressId = 1 AND EmployeeNumber = 101;

        UPDATE PhysicalAddress
        SET City = 'LONDON LONDON'
        WHERE AddressId = 1 AND EmployeeNumber = 101;
    COMMIT;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `arveldusarve`
--

CREATE TABLE `arveldusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL
) ;

--
-- Andmete tõmmistamine tabelile `arveldusarve`
--

INSERT INTO `arveldusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 300.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `hoiusarve`
--

CREATE TABLE `hoiusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL
) ;

--
-- Andmete tõmmistamine tabelile `hoiusarve`
--

INSERT INTO `hoiusarve` (`KontoId`, `KliendiNr`, `Omanik`, `Saldo`) VALUES
(1, 201, 'Mari Maasikas', 1200.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `mailingaddress`
--

CREATE TABLE `mailingaddress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `mailingaddress`
--

INSERT INTO `mailingaddress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON12', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `physicaladdress`
--

CREATE TABLE `physicaladdress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `physicaladdress`
--

INSERT INTO `physicaladdress` (`AddressId`, `EmployeeNumber`, `HouseNumber`, `StreetAddress`, `City`, `PostalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON', 'CR27DW');

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `arveldusarve`
--
ALTER TABLE `arveldusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `hoiusarve`
--
ALTER TABLE `hoiusarve`
  ADD PRIMARY KEY (`KontoId`);

--
-- Indeksid tabelile `mailingaddress`
--
ALTER TABLE `mailingaddress`
  ADD PRIMARY KEY (`AddressId`);

--
-- Indeksid tabelile `physicaladdress`
--
ALTER TABLE `physicaladdress`
  ADD PRIMARY KEY (`AddressId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
