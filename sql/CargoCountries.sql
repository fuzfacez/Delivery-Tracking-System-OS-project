-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2023 at 01:52 PM
-- Server version: 8.0.35-0ubuntu0.22.04.1
-- PHP Version: 8.1.2-1ubuntu2.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `osTermProj`
--

-- --------------------------------------------------------

--
-- Table structure for table `CargoCountries`
--

CREATE TABLE `CargoCountries` (
  `Country` varchar(50) NOT NULL,
  `CustomsDuty` decimal(10,2) DEFAULT NULL,
  `CashLimit` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `CargoCountries`
--

INSERT INTO `CargoCountries` (`Country`, `CustomsDuty`, `CashLimit`) VALUES
('Armenia', '35.00', '7600.00'),
('Austria', '42.00', '8300.00'),
('Azerbaijan', '37.00', '7700.00'),
('Belarus', '33.00', '7200.00'),
('Belgium', '47.00', '8200.00'),
('Canada', '55.00', '12000.00'),
('China', '50.00', '10000.00'),
('Czech Republic', '44.00', '8600.00'),
('Denmark', '45.00', '8800.00'),
('Egypt', '42.00', '8900.00'),
('Finland', '46.00', '8900.00'),
('France', '45.00', '8000.00'),
('Georgia', '39.00', '7800.00'),
('Germany', '50.00', '10000.00'),
('Greece', '43.00', '8400.00'),
('Hungary', '39.00', '8100.00'),
('Ireland', '49.00', '9400.00'),
('Italy', '48.00', '8500.00'),
('Japan', '45.00', '9000.00'),
('Kazakhstan', '34.00', '7300.00'),
('Kyrgyzstan', '30.00', '6900.00'),
('Moldova', '34.00', '7200.00'),
('Netherlands', '52.00', '9500.00'),
('Norway', '55.00', '9700.00'),
('Poland', '37.00', '7700.00'),
('Portugal', '38.00', '7800.00'),
('Qatar', '30.00', '5000.00'),
('Russia', '35.00', '6000.00'),
('Saudi Arabia', '40.00', '7000.00'),
('Slovakia', '41.00', '8000.00'),
('South Korea', '47.00', '9200.00'),
('Spain', '40.00', '7500.00'),
('Sweden', '50.00', '9200.00'),
('Switzerland', '60.00', '11000.00'),
('Tajikistan', '29.00', '6800.00'),
('Turkey', '48.00', '9300.00'),
('Turkmenistan', '31.00', '7000.00'),
('United Arab Emirates', '55.00', '11000.00'),
('United Kingdom', '55.00', '9000.00'),
('USA', '60.00', '15000.00'),
('Uzbekistan', '32.00', '7100.00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `CargoCountries`
--
ALTER TABLE `CargoCountries`
  ADD PRIMARY KEY (`Country`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
