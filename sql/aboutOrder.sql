-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 17, 2023 at 12:32 AM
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
-- Table structure for table `aboutOrder`
--

CREATE TABLE `aboutOrder` (
  `senderName` varchar(50) NOT NULL,
  `receiverName` varchar(50) NOT NULL,
  `transportType` varchar(50) NOT NULL,
  `sendingDateddmmyyyy` varchar(50) NOT NULL,
  `approxReceiveDate` varchar(50) NOT NULL,
  `orderStatus` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `productID` int NOT NULL,
  `Barcode` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `aboutOrder`
--

INSERT INTO `aboutOrder` (`senderName`, `receiverName`, `transportType`, `sendingDateddmmyyyy`, `approxReceiveDate`, `orderStatus`, `productID`, `Barcode`) VALUES
('Isabella Wong', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 1, 'ABC123XYZ456'),
('Isabella Wong', 'Mason Taylor ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 2, 'DEF456UVW789'),
('Isabella Wong', 'Maria Volkova ', 'car', '15.11.2023', '03.01.2024', 'on its way', 3, 'GHI789LMN123'),
('Isabella Wong', 'Lily Chang ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 4, 'JKL234OPQ567'),
('Isabella Wong', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 5, 'MNO456PQR789'),
('Isabella Wong', 'Mason Taylor ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 6, 'PQR789STU012'),
('Isabella Wong', 'Maria Volkova ', 'car', '15.11.2023', '03.01.2024', 'on its way', 7, 'VWX012YZA345'),
('Isabella Wong', 'Lily Chang ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 8, 'BCD678EFG901'),
('Isabella Wong', 'Felix Keller ', 'airplane', '11.05.2022', '03.01.2023', 'in warehouse', 9, 'GHI123JKL456'),
('Isabella Wong', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 10, 'LMN789OPQ012'),
('Isabella Wong', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 11, 'OPQ345RST678'),
('Isabella Wong', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 12, 'UVW901XYZ234'),
('Isabella Wong', 'Mason Taylor ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 13, 'YZA345BCD678'),
('Isabella Wong', 'Maria Volkova ', 'car', '15.11.2023', '03.01.2024', 'on its way', 14, 'EFG901HIJ234'),
('Isabella Wong', 'Lily Chang ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 15, 'IJK567LMN890'),
('Isabella Wong', 'Felix Keller ', 'airplane', '11.05.2022', '03.01.2023', 'in warehouse', 16, 'MNO890PQR123'),
('Isabella Wong', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 17, 'RST234UVW567'),
('Isabella Wong', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 18, 'XYZ678ABC901'),
('Isabella Wong', 'Noah Martinez ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 19, 'BCD012EFG345'),
('Isabella Wong', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 20, 'EFG567HIJ890'),
('Isabella Wong', 'Elijah Williams', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 21, 'IJK123LMN456'),
('Isabella Wong', 'Sophia Wagner ', 'car', '15.12.2023', '03.05.2024', 'on its way', 22, 'OPQ678RST901'),
('Isabella Wong', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 23, 'UVW234XYZ567'),
('Isabella Wong', 'Mia Sullivan ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 24, 'ABC789DEF012'),
('Isabella Wong', ' Zoe Mitchell  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 25, 'GHI345JKL678'),
('Isabella Wong', ' Ava Harrison ', 'car', '15.12.2023', '03.05.2024', 'on its way', 26, 'MNO901PQR234'),
('Isabella Wong', 'Park Jaehyun   ', 'car', '15.12.2023', '03.05.2024', 'on its way', 27, 'RST456UVW789'),
('Sergei Popov ', 'Sarah Becker', 'car', '05.12.2023', '01.05.2024', 'on its way', 28, 'XYZ012ABC345'),
('Sergei Popov ', 'Mason Taylor ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 29, 'BCD567EFG890'),
('Sergei Popov ', 'Maria Volkova ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 30, 'EFG901HIJ234'),
('Sergei Popov ', 'Lily Chang ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 31, 'IJK567LMN890'),
('Sergei Popov ', 'Felix Keller ', 'car', '15.12.2023', '03.05.2024', 'on its way', 32, 'OPQ123RST456'),
('Sergei Popov ', ' Moritz Schulz ', 'airplanе', '15.12.2023', '03.05.2024', 'on its way', 33, 'UVW678XYZ901'),
('Sergei Popov ', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 34, 'ABC345DEF678'),
('Sergei Popov ', 'Noah Martinez ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 35, 'GHI901JKL234'),
('Sergei Popov ', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 36, 'MNO567PQR890'),
('Sergei Popov ', 'Elijah Williams', 'car', '15.12.2023', '03.05.2024', 'on its way', 37, 'RST123UVW456'),
('Sergei Popov ', 'Sophia Wagner ', 'car', '15.12.2023', '03.05.2024', 'on its way', 38, 'XYZ678ABC901'),
('Sergei Popov ', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 39, 'EFG901HIJ234'),
('Sergei Popov ', ' Andrei Sokolov ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 40, 'IJK567LMN890'),
('Sergei Popov ', 'Mia Sullivan ', 'car', '15.12.2023', '03.05.2024', 'on its way', 41, 'OPQ123RST456'),
('Sergei Popov ', ' Zoe Mitchell  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 42, 'UVW678XYZ901'),
('Sergei Popov ', ' Ava Harrison ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 43, 'ABC345DEF678'),
('Sergei Popov ', 'Park Jaehyun   ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 44, 'GHI901JKL234'),
('Sergei Popov ', 'Maximilian Müller ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 45, 'MNO567PQR890'),
('Gabriel Foster   ', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 46, 'RST123UVW456'),
('Gabriel Foster   ', 'Mason Taylor ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 47, 'XYZ678ABC901'),
('Gabriel Foster   ', 'Maria Volkova ', 'car', '15.12.2023', '03.05.2024', 'on its way', 48, 'EFG901HIJ234'),
('Maximilian Müller ', 'Lily Chang ', 'car', '15.12.2023', '03.05.2024', 'on its way', 49, 'IJK567LMN890'),
('Maximilian Müller ', 'Felix Keller ', 'car', '15.12.2023', '03.05.2024', 'on its way', 50, 'OPQ123RST456'),
('Maximilian Müller ', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 51, 'DEF456UVW789'),
('Maximilian Müller ', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 52, 'GHI789LMN123'),
('Maximilian Müller ', 'Noah Martinez ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 53, 'JKL234OPQ567'),
('Maximilian Müller ', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 54, 'MNO456PQR789'),
('Maximilian Müller ', 'Sophia Wagner ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 55, 'PQR789STU012'),
('Maximilian Müller ', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 56, 'VWX012YZA345'),
('Maximilian Müller ', ' Andrei Sokolov ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 57, 'BCD678EFG901'),
('Isabella Wong', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 58, 'GHI123JKL456'),
('Isabella Wong', 'Mason Taylor ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 59, 'LMN789OPQ012'),
('Isabella Wong', 'Maria Volkova ', 'car', '15.11.2023', '03.01.2024', 'on its way', 60, 'OPQ345RST678'),
('Isabella Wong', 'Lily Chang ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 61, 'STU901UVW234'),
('Isabella Wong', 'Felix Keller ', 'airplane', '11.05.2022', '03.01.2023', 'in warehouse', 62, 'XYZ234ABC567'),
('Isabella Wong', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 63, 'ABC567DEF890'),
('Isabella Wong', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 64, 'DEF890GHI123'),
('Isabella Wong', 'Noah Martinez ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 65, 'GHI123IJK456'),
('Isabella Wong', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 66, 'IJK456LMN789'),
('Isabella Wong', 'Elijah Williams', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 67, 'LMN789OPQ012'),
('Isabella Wong', 'Sophia Wagner ', 'car', '15.12.2023', '03.05.2024', 'on its way', 68, 'OPQ012PQR345'),
('Isabella Wong', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 69, 'PQR345QRS678'),
('Isabella Wong', 'Mia Sullivan ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 70, 'QRS678RST901'),
('Isabella Wong', ' Zoe Mitchell  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 71, 'RST901STU234'),
('Isabella Wong', ' Ava Harrison ', 'car', '15.12.2023', '03.05.2024', 'on its way', 72, 'STU234TUV567'),
('Isabella Wong', 'Park Jaehyun   ', 'car', '15.12.2023', '03.05.2024', 'on its way', 73, 'TUV567UVW890'),
('Sergei Popov ', 'Sarah Becker', 'car', '05.12.2023', '01.05.2024', 'on its way', 74, 'UVW890VWX123'),
('Sergei Popov ', 'Mason Taylor ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 75, 'VWX123WXY456'),
('Sergei Popov ', 'Maria Volkova ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 76, 'WXY456XYZ789'),
('Sergei Popov ', 'Lily Chang ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 77, 'XYZ789YZA012'),
('Sergei Popov ', 'Felix Keller ', 'car', '15.12.2023', '03.05.2024', 'on its way', 78, 'YZA012ZAB345'),
('Sergei Popov ', ' Moritz Schulz ', 'airplanе', '15.12.2023', '03.05.2024', 'on its way', 79, 'ZAB345ABC678'),
('Sergei Popov ', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 80, 'ABC678BCD901'),
('Sergei Popov ', 'Noah Martinez ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 81, 'BCD901CDE234'),
('Sergei Popov ', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 82, 'CDE234DEF567'),
('Sergei Popov ', 'Elijah Williams', 'car', '15.12.2023', '03.05.2024', 'on its way', 83, 'DEF567EFG890'),
('Sergei Popov ', 'Sophia Wagner ', 'car', '15.12.2023', '03.05.2024', 'on its way', 84, 'EFG890FGH123'),
('Sergei Popov ', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 85, 'FGH123GHI456'),
('Sergei Popov ', ' Andrei Sokolov ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 86, 'GHI456HIJ789'),
('Sergei Popov ', 'Mia Sullivan ', 'car', '15.12.2023', '03.05.2024', 'on its way', 87, 'IJK789JKL012'),
('Sergei Popov ', ' Zoe Mitchell  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 88, 'LMN012MNO345'),
('Sergei Popov ', ' Ava Harrison ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 89, 'OPQ345PQR678'),
('Sergei Popov ', 'Park Jaehyun   ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 90, 'QRS678RST901'),
('Sergei Popov ', 'Maximilian Müller ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 91, 'STU901TUV234'),
('Gabriel Foster   ', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 92, 'UVW234VWX567'),
('Gabriel Foster   ', 'Mason Taylor ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 93, 'WXY567XYZ890'),
('Gabriel Foster   ', 'Maria Volkova ', 'car', '15.12.2023', '03.05.2024', 'on its way', 94, 'XYZ890YZA123'),
('Maximilian Müller ', 'Lily Chang ', 'car', '15.12.2023', '03.05.2024', 'on its way', 95, 'ZAB123ABC456'),
('Maximilian Müller ', 'Felix Keller ', 'car', '15.12.2023', '03.05.2024', 'on its way', 96, 'ABC456BCD789'),
('Maximilian Müller ', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 97, 'CDE789DEF012'),
('Maximilian Müller ', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 98, 'EFG012HIJ345'),
('Maximilian Müller ', 'Noah Martinez ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 99, 'HIJ345IJK678'),
('Maximilian Müller ', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 100, 'IJK678JKL901'),
('Maximilian Müller ', 'Sophia Wagner ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 101, 'KLM901LMN234'),
('Maximilian Müller ', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 102, 'LMN234MNO567'),
('Maximilian Müller ', ' Andrei Sokolov ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 103, 'MNO567NOP890'),
('Isabella Wong', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 104, 'NOP890OPQ123'),
('Isabella Wong', 'Mason Taylor ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 105, 'OPQ123PQR456'),
('Isabella Wong', 'Maria Volkova ', 'car', '15.11.2023', '03.01.2024', 'on its way', 106, 'PQR456QRS789'),
('Isabella Wong', 'Lily Chang ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 107, 'QRS789RST012'),
('Isabella Wong', 'Felix Keller ', 'airplane', '11.05.2022', '03.01.2023', 'in warehouse', 108, 'RST012STU345'),
('Isabella Wong', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 109, 'STU345TUV678'),
('Isabella Wong', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 110, 'TUV678UVW901'),
('Isabella Wong', 'Noah Martinez ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 111, 'UVW901VWX234'),
('Isabella Wong', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 112, 'VWX234WXY567'),
('Isabella Wong', 'Elijah Williams', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 113, 'WXY567XYZ890'),
('Isabella Wong', 'Sophia Wagner ', 'car', '15.12.2023', '03.05.2024', 'on its way', 114, 'XYZ890YZA123'),
('Isabella Wong', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 115, 'YZA123ZAB456'),
('Isabella Wong', 'Mia Sullivan ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 116, 'ZAB456ABC789'),
('Isabella Wong', ' Zoe Mitchell  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 117, 'ABC789BCD012'),
('Isabella Wong', ' Ava Harrison ', 'car', '15.12.2023', '03.05.2024', 'on its way', 118, 'BCD012CDE345'),
('Isabella Wong', 'Park Jaehyun   ', 'car', '15.12.2023', '03.05.2024', 'on its way', 119, 'CDE345DEF678'),
('Sergei Popov ', 'Sarah Becker', 'car', '05.12.2023', '01.05.2024', 'on its way', 120, 'DEF678EFG901'),
('Sergei Popov ', 'Mason Taylor ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 121, 'EFG901FGH234'),
('Sergei Popov ', 'Maria Volkova ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 122, 'FGH234GHI567'),
('Sergei Popov ', 'Lily Chang ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 123, 'GHI567HIJ890'),
('Sergei Popov ', 'Felix Keller ', 'car', '15.12.2023', '03.05.2024', 'on its way', 124, 'HIJ890IJK123'),
('Sergei Popov ', ' Moritz Schulz ', 'airplanе', '15.12.2023', '03.05.2024', 'on its way', 125, 'IJK123JKL456'),
('Sergei Popov ', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 126, 'JKL456KLM789'),
('Sergei Popov ', 'Noah Martinez ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 127, 'KLM789LMN012'),
('Sergei Popov ', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 128, 'LMN012MNO345'),
('Sergei Popov ', 'Elijah Williams', 'car', '15.12.2023', '03.05.2024', 'on its way', 129, 'MNO345NOP678'),
('Sergei Popov ', 'Sophia Wagner ', 'car', '15.12.2023', '03.05.2024', 'on its way', 130, 'NOP678OPQ901'),
('Sergei Popov ', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 131, 'OPQ901PQR234'),
('Sergei Popov ', ' Andrei Sokolov ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 132, 'PQR234QRS567'),
('Sergei Popov ', 'Mia Sullivan ', 'car', '15.12.2023', '03.05.2024', 'on its way', 133, 'QRS567RST890'),
('Sergei Popov ', ' Zoe Mitchell  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 134, 'RST890STU123'),
('Sergei Popov ', ' Ava Harrison ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 135, 'STU123TUV456'),
('Sergei Popov ', 'Park Jaehyun   ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 136, 'TUV456UVW789'),
('Sergei Popov ', 'Maximilian Müller ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 137, 'UVW789VWX012'),
('Gabriel Foster   ', 'Sarah Becker', 'airplane', '05.12.2023', '01.05.2024', 'on its way', 138, 'VWX012WXY345'),
('Gabriel Foster   ', 'Mason Taylor ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 139, 'WXY345XYZ678'),
('Gabriel Foster   ', 'Maria Volkova ', 'car', '15.12.2023', '03.05.2024', 'on its way', 140, 'XYZ678YZA901'),
('Maximilian Müller ', 'Lily Chang ', 'car', '15.12.2023', '03.05.2024', 'on its way', 141, 'GHI456HIJ789'),
('Maximilian Müller ', 'Felix Keller ', 'car', '15.12.2023', '03.05.2024', 'on its way', 142, 'IJK789JKL012'),
('Maximilian Müller ', ' Moritz Schulz ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 143, 'LMN012MNO345'),
('Maximilian Müller ', 'Kim Taehyun', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 144, 'OPQ345PQR678'),
('Maximilian Müller ', 'Noah Martinez ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 145, 'QRS678RST901'),
('Maximilian Müller ', ' Kang Minwoo  ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 146, 'STU901TUV234'),
('Maximilian Müller ', 'Sophia Wagner ', 'ship', '15.12.2023', '03.05.2024', 'on its way', 147, 'UVW234VWX567'),
('Maximilian Müller ', 'Grace Robinson ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 148, 'WXY567XYZ890'),
('Maximilian Müller ', ' Andrei Sokolov ', 'airplane', '15.12.2023', '03.05.2024', 'on its way', 149, 'XYZ890YZA123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aboutOrder`
--
ALTER TABLE `aboutOrder`
  ADD PRIMARY KEY (`productID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aboutOrder`
--
ALTER TABLE `aboutOrder`
  MODIFY `productID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
