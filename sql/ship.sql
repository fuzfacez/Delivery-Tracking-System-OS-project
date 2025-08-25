-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2023 at 01:53 PM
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
-- Table structure for table `ship`
--

CREATE TABLE `ship` (
  `location` varchar(255) DEFAULT NULL,
  `container_number` varchar(50) DEFAULT NULL,
  `transport_type` varchar(50) DEFAULT NULL,
  `transport_name` varchar(100) DEFAULT NULL,
  `transport_serial_number` varchar(50) DEFAULT NULL,
  `max_weight` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ship`
--

INSERT INTO `ship` (`location`, `container_number`, `transport_type`, `transport_name`, `transport_serial_number`, `max_weight`) VALUES
('Finland', '852963', 'Ship', 'Finnish Ocean Carriers', 'FIN011', '72000.00'),
('France', '147258', 'Ship', 'French Maritime Co.', 'FRA012', '73000.00'),
('Georgia', '258369', 'Ship', 'Georgian Shipping', 'GEO013', '64000.00'),
('Germany', '369147', 'Ship', 'German Seafaring', 'GER014', '71000.00'),
('Greece', '951753', 'Ship', 'Greek Oceanic', 'GRE015', '60000.00'),
('Hungary', '456321', 'Ship', 'Hungarian Maritime', 'HUN016', '72000.00'),
('Ireland', '654123', 'Ship', 'Irish Sea Transport', 'IRE017', '67000.00'),
('Italy', '789654', 'Ship', 'Italian Cargo Services', 'ITA018', '69000.00'),
('Japan', '321654', 'Ship', 'Japanese Shipping Co.', 'JPN019', '70000.00'),
('Kazakhstan', '987654', 'Ship', 'Kazakhstani Ocean Carriers', 'KAZ020', '74000.00'),
('Kyrgyzstan', '654789', 'Ship', 'Kyrgyz Cargo Transport', 'KGZ021', '56000.00'),
('Moldova', '852147', 'Ship', 'Moldovan Maritime', 'MDA022', '71000.00'),
('Netherlands', '147852', 'Ship', 'Dutch Sea Logistics', 'NLD023', '72000.00'),
('Norway', '369741', 'Ship', 'Norwegian Oceanic', 'NOR024', '66000.00'),
('Poland', '654789', 'Ship', 'Polish Maritime', 'POL025', '60000.00'),
('Portugal', '123789', 'Ship', 'Portuguese Cargo', 'POR026', '72000.00'),
('Qatar', '456123', 'Ship', 'Qatari Sea Transport', 'QAT027', '53000.00'),
('Russia', '789456', 'Ship', 'Russian Maritime Co.', 'RUS028', '63000.00'),
('Saudi Arabia', '987654', 'Ship', 'Saudi Oceanic Services', 'SAU029', '70000.00'),
('Slovakia', '123456', 'Ship', 'Slovakian Sea Carriers', 'SVK030', '59000.00'),
('South Korea', '987654', 'Ship', 'Korean Maritime', 'KOR031', '65000.00'),
('Spain', '321654', 'Ship', 'Spanish Cargo', 'ESP032', '57000.00'),
('Sweden', '654321', 'Ship', 'Swedish Oceanic', 'SWE033', '71000.00'),
('Switzerland', '456789', 'Ship', 'Swiss Maritime', 'SUI034', '74000.00'),
('Tajikistan', '987123', 'Ship', 'Tajik Sea Transport', 'TAJ035', '55000.00'),
('Turkey', '654987', 'Ship', 'Turkish Maritime', 'TUR036', '73000.00'),
('Turkmenistan', '123987', 'Ship', 'Turkmen Cargo Services', 'TKM037', '60000.00'),
('United Arab Emirates', '321987', 'Ship', 'UAE Shipping Co.', 'UAE038', '70000.00'),
('United Kingdom', '789456', 'Ship', 'UK Seafaring', 'UK039', '72000.00'),
('USA', '654987', 'Ship', 'American Oceanic', 'USA040', '68000.00'),
('Uzbekistan', '789321', 'Ship', 'Uzbek Cargo Transport', 'UZB041', '74000.00'),
('Vietnam', '456987', 'Ship', 'Vietnamese Maritime', 'VNM042', '61000.00'),
('Australia', '321789', 'Ship', 'Australian Shipping', 'AUS043', '73000.00'),
('New Zealand', '789321', 'Ship', 'New Zealand Sea Carriers', 'NZL044', '69000.00'),
('Brazil', '654987', 'Ship', 'Brazilian Oceanic', 'BRA045', '67000.00'),
('Argentina', '321654', 'Ship', 'Argentinian Maritime', 'ARG046', '62000.00'),
('Chile', '987321', 'Ship', 'Chilean Cargo Transport', 'CHL047', '72000.00'),
('Peru', '456789', 'Ship', 'Peruvian Sea Transport', 'PER048', '70000.00'),
('South Africa', '789654', 'Ship', 'South African Oceanic', 'ZAF049', '73000.00'),
('Nigeria', '321987', 'Ship', 'Nigerian Maritime', 'NGA050', '69000.00'),
('Armenia', '231224', 'Ship', 'Armenian Shipping', 'ARM001', '55000.00'),
('Austria', '875312', 'Ship', 'Austrian Transport Co.', 'AUS002', '62000.00'),
('Azerbaijan', '643789', 'Ship', 'Azerbaijan Maritime', 'AZE003', '58000.00'),
('Belarus', '984562', 'Ship', 'Belarusian Cargo', 'BEL004', '56000.00'),
('Belgium', '325698', 'Ship', 'Belgian Shipping Ltd.', 'BEL005', '53000.00'),
('Canada', '456789', 'Ship', 'Canadian Oceanic', 'CAN006', '70000.00'),
('China', '789123', 'Ship', 'Chinese Sea Transport', 'CHN007', '65000.00'),
('Czech Republic', '159357', 'Ship', 'Czech Maritime Services', 'CZE008', '72000.00'),
('Denmark', '753951', 'Ship', 'Danish Maritime', 'DEN009', '60000.00'),
('Egypt', '369852', 'Ship', 'Egyptian Sea Logistics', 'EGY010', '67000.00');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
