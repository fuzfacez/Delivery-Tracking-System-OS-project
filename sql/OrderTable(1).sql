-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 18, 2023 at 09:54 PM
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
-- Database: `OSproject`
--

-- --------------------------------------------------------

--
-- Table structure for table `OrderTable`
--

CREATE TABLE `OrderTable` (
  `id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `weight` decimal(10,2) DEFAULT NULL,
  `size` varchar(50) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `tracknumber` varchar(20) DEFAULT NULL,
  `deliveryAddress` varchar(255) DEFAULT NULL,
  `recieverName` varchar(100) DEFAULT NULL,
  `sendingDateddmmyyyy` date DEFAULT NULL,
  `approxReceiveDate` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `currentLocation` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `OrderTable`
--

INSERT INTO `OrderTable` (`id`, `name`, `weight`, `size`, `type`, `price`, `tracknumber`, `deliveryAddress`, `recieverName`, `sendingDateddmmyyyy`, `approxReceiveDate`, `status`, `currentLocation`) VALUES
(1, 'Iphone 15', '1.00', '423', 'electronics', '900.00', 'RLW170275537', NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'Samsung S20', '0.30', '40*50', 'electronics', '500.00', 'RLW170275820', 'Uzbekistan', 'UlugbekMakhkamov', '2023-12-17', '2024-01-10', 'on his way', NULL),
(3, 'Apple Airpods 2', '0.10', '10*10', 'headphones', '200.00', 'RLW170276358', 'Germany', 'Sergey Gopnik', '2023-12-17', '2024-01-10', 'on his way', NULL),
(4, 'Lenovo ideapad 5 pro', '1.90', '40*50', 'electronics', '1000.00', 'RLW170291629', 'Italy', 'Sergey Masimov', '2023-12-18', '2024-01-11', 'on his way', 'Uzbekistan, Tashkent, centre 2-23-23'),
(5, 'Chair ', '3.00', '100*100', 'furniture', '50.00', 'RLW170291776', 'China ', 'Aleks Lee', '2023-12-18', '2024-01-11', 'on his way', 'Uzbekistan, Tashkent, Oloy Bozori 5');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `OrderTable`
--
ALTER TABLE `OrderTable`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `OrderTable`
--
ALTER TABLE `OrderTable`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
