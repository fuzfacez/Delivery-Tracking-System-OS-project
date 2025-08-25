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
-- Table structure for table `post_office`
--

CREATE TABLE `post_office` (
  `id` int NOT NULL,
  `country` varchar(50) DEFAULT NULL,
  `town` varchar(50) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `post_office`
--

INSERT INTO `post_office` (`id`, `country`, `town`, `address`) VALUES
(1, 'Uzbekistan', 'Tashkent', 'Almazor district, Kara-kamish 1/4 district, house 28 (opposite Avtosalon)'),
(2, 'Uzbekistan', 'Tashkent', 'Almazor district, Kara-kamish 1/4 district, house 28 (opposite Avtosalon)'),
(3, 'Uzbekistan', 'Tashkent', 'Chilonzor district, Sharq district, 24 (Algorithm Basket)'),
(4, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Bogishamol street, 3rd house (TATU)'),
(5, 'Uzbekistan', 'Tashkent', 'Mirzo Ulugbek district, Mirzo Ulugbek street, house 87'),
(6, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Intersection of Fergana road and THAY (Koyliq) streets'),
(7, 'Uzbekistan', 'Tashkent', 'Almazor district, Student Street, 2nd house'),
(8, 'Uzbekistan', 'Tashkent', 'Shaikhontohur district, Jangoh region, 2 houses (Sebzor)'),
(9, 'Uzbekistan', 'Tashkent', 'Uchtepa district, district 23, house 59 (Farhod market)'),
(10, 'Uzbekistan', 'Tashkent', 'Shaikhontohur district, Farobi street 21a (new TashMI)'),
(11, 'Uzbekistan', 'Tashkent', 'Zharkurgan street, Yashnabad district, Tashkent city'),
(12, 'Uzbekistan', 'Tashkent', 'Mirzo Ulugbek district, Yalongoch street, 2nd house'),
(13, 'Uzbekistan', 'Tashkent', 'Uchtepa district, 24th quarter, Lutfiy street, 14th house (Vatan)'),
(14, 'Uzbekistan', 'Tashkent', 'Abdurauf Fitrat street, house 83'),
(15, 'Uzbekistan', 'Tashkent', 'Yakkasaray district, 29 Boshlik street'),
(16, 'Uzbekistan', 'Tashkent', 'Zulfiyakhanim street, 18th house'),
(17, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Gulistan street, 4th house'),
(18, 'Uzbekistan', 'Tashkent', 'Shokirariq street, 25 house'),
(19, 'Uzbekistan', 'Tashkent', 'Sag\'bon street, 37/1 house'),
(20, 'Uzbekistan', 'Tashkent', 'Shaikhontohur district, Makhtumkuli 1st proezd, 6 (Huvaido)'),
(21, 'Uzbekistan', 'Tashkent', 'Mirzo Ulugbek district, Sayram street, house 35'),
(22, 'Uzbekistan', 'Tashkent', 'Yangihayat district, Dostlik street, 2nd house A'),
(23, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Asia street, 16th house'),
(24, 'Uzbekistan', 'Tashkent', 'Almazor district, Karasaroy street, house 249/2'),
(25, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Great Silk Road district, house 60'),
(26, 'Uzbekistan', 'Tashkent', 'Shaikhontohur district, Jangoh district, 11 house'),
(27, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Karasuv street, 17th house (Aviasozlar)'),
(28, 'Uzbekistan', 'Tashkent', 'Yakkasaray district, Sh. 55 Sh. Rustaveli street'),
(29, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Asia street, house 88'),
(30, 'Uzbekistan', 'Tashkent', 'Chilonzor district, 6th quarter, 44th house (M. Ulugbek subway)'),
(31, 'Uzbekistan', 'Tashkent', 'Almazor district, Sebzor street, 2nd house'),
(32, 'Uzbekistan', 'Tashkent', 'Mirabad district, New Koyliq MFY, Koyliq 4th district'),
(33, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Amir Temur avenue, 70th house'),
(34, 'Uzbekistan', 'Tashkent', 'Uchtepa district, district 14, house 11'),
(35, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Chinabad street, 1st house'),
(36, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Karasuv district, 2nd district, 18th house'),
(37, 'Uzbekistan', 'Tashkent', 'Sirgali district, Sirgali 2nd district, 2 houses'),
(38, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Feruza street, 7th A house'),
(39, 'Uzbekistan', 'Tashkent', 'Sirgali district, district 8A, house 3'),
(40, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Kokcha Darvoza street, 581'),
(41, 'Uzbekistan', 'Tashkent', 'Mirzo Ulugbek district, Karasuv 6 massif, 11 house'),
(42, 'Uzbekistan', 'Tashkent', 'Mirabad district, Fidokor street, 30th house'),
(43, 'Uzbekistan', 'Tashkent', 'Shaikhontohur district, Navoi street, 2b-house'),
(44, 'Uzbekistan', 'Tashkent', 'Almazor district, Tansikboyev street, 1 house'),
(45, 'Uzbekistan', 'Tashkent', 'Yunusabad district, 3rd quarter, 23 house'),
(46, 'Uzbekistan', 'Tashkent', 'Chilonzor district, 2nd quarter, house 72'),
(47, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Oloy district, 16th house'),
(48, 'Uzbekistan', 'Tashkent', 'Yakkasaray district, Imam al-Termezi street, house 51'),
(49, 'Uzbekistan', 'Tashkent', 'Sirgali district, Kurvchi district, 23rd house'),
(50, 'Uzbekistan', 'Tashkent', 'Chilonzor district, 2nd quarter, house 72'),
(51, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Oloy district, 16th house'),
(52, 'Uzbekistan', 'Tashkent', 'Yakkasaray district, Imam al-Termezi street, house 51'),
(53, 'Uzbekistan', 'Tashkent', 'Sirgali district, Kurvchi district, 23rd house'),
(54, 'Uzbekistan', 'Tashkent', 'Mirzo Ulugbek district, Mustaqillik street, house 79'),
(55, 'Uzbekistan', 'Tashkent', 'Sirgali district, 4th district'),
(56, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Lutfiy street, house 57'),
(57, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Foziltepa street, 17th A house'),
(58, 'Uzbekistan', 'Tashkent', 'Aviasozlar 1st tor street, 14th house'),
(59, 'Uzbekistan', 'Tashkent', 'Sheikhontohur district, Ibn Sino-2 district, 9th house'),
(60, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, TTZ district, 2nd district, house 22'),
(61, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Great Silk Road region, 31 houses (Ecopark)'),
(62, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Yunusabad district, 13th district, house 53/1'),
(63, 'Uzbekistan', 'Tashkent', 'Sirgali district, Kaylyk district, 7th quarter'),
(64, 'Uzbekistan', 'Tashkent', 'Aviasozlar district, 1st district, 116th house'),
(65, 'Uzbekistan', 'Tashkent', 'Bogishamol street, 21st house'),
(66, 'Uzbekistan', 'Tashkent', 'Yangihayat district, 16th dahasi, 15th house'),
(67, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Yunusabad district, 9th dahasi, 12th house'),
(68, 'Uzbekistan', 'Tashkent', 'Sirgali district, Shokirariq street'),
(69, 'Uzbekistan', 'Tashkent', 'Chilanzor district, Al-Khorazmi-2, house 50'),
(70, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Aviasozlar district, 4th daha, 14th house'),
(71, 'Uzbekistan', 'Tashkent', 'Almazor district, Karasaroy street, house 222'),
(72, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Yunusabad district, 4th dahasi, 22nd house'),
(73, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Makhtumkuli street, house 117'),
(74, 'Uzbekistan', 'Tashkent', 'ashnabad district, Parkent street, 3rd A house'),
(75, 'Uzbekistan', 'Tashkent', 'Bektemir district, Vodnik region, 12th house'),
(76, 'Uzbekistan', 'Tashkent', 'Almazor district, Karaskamish district, 2/1 house, 8th house'),
(77, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Chilonzor region, 12th dahashi, 7th house'),
(78, 'Uzbekistan', 'Tashkent', 'Sirgali district, Sirgali-1 region, Sirgali district, Tashkent city'),
(79, 'Uzbekistan', 'Tashkent', 'Mirabad district, Talimarjon street, 10th house'),
(80, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Chilonzor region, 11th dahashi, 34th house'),
(81, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Ferghana Yoli street, house 541'),
(82, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Parkent street, 9th house'),
(83, 'Uzbekistan', 'Tashkent', 'Karakamish, Almazor district, Tashkent city'),
(84, 'Uzbekistan', 'Tashkent', 'Almazor district, Karaskamish district, 1/2 dahasi, 7th A house'),
(85, 'Uzbekistan', 'Tashkent', 'Shaikhontohur district, Bunyodkor avenue, 8th house'),
(86, 'Uzbekistan', 'Tashkent', 'Koksaroy street, 18th house'),
(87, 'Uzbekistan', 'Tashkent', 'Chilonzor district, 20th quarter, 23rd house'),
(88, 'Uzbekistan', 'Tashkent', 'Chilonzor district, 11th district, 4th house'),
(89, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Yunusabad district, 8th dahasi, 29th house'),
(90, 'Uzbekistan', 'Tashkent', 'Yangihayat district, Navruz street, 7th house'),
(91, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Chilonzor district, 11th district, 43rd house'),
(92, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Chilonzor district, G9a dahasi, 3rd house'),
(93, 'Uzbekistan', 'Tashkent', 'Mirabad district,1st daha, 21st house, Koyliq district'),
(94, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Hosiyat street, 15th A house'),
(95, 'Uzbekistan', 'Tashkent', 'Beruni street, Gulabad region, Sheikhontohur district, Tashkent city'),
(96, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Ohangaron yoli street, house 70'),
(97, 'Uzbekistan', 'Tashkent', 'Yangihayot district, 8th construction area, 20th house'),
(98, 'Uzbekistan', 'Tashkent', 'Ahmed Donish street, house 59'),
(99, 'Uzbekistan', 'Tashkent', 'Yakkasaray district, Sh. Rustavelli street, 122 (Bratskiye Mogily)'),
(100, 'Uzbekistan', 'Tashkent', 'Yunusabad district, district 14, A. Donish street (Korzinka)'),
(101, 'Uzbekistan', 'Tashkent', 'Yunusabad district, 18th dahasi, 3rd A house'),
(102, 'Uzbekistan', 'Tashkent', 'Sirgali district, 2nd floor, 46th house'),
(103, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Feruza street, house 27'),
(104, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Yalongoch district, house 66'),
(105, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Shirin street, 27th house'),
(106, 'Uzbekistan', 'Tashkent', 'Yashnabad district, 3rd district, 45th house'),
(107, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Tuzel region, 1st floor, house 26/1'),
(108, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Farhod neighborhood, 7th B house'),
(109, 'Uzbekistan', 'Tashkent', 'Yangihayot district, Mehrigiya street, 85/1 house'),
(110, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Farhod street, 3rd B house'),
(111, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Chilonzor district, 30th district, 49th house'),
(112, 'Uzbekistan', 'Tashkent', 'Yunusabad district, Kashgar district, 1st house'),
(113, 'Uzbekistan', 'Tashkent', 'Yakkasaray district, Vosit Vokhidov street, house 118'),
(114, 'Uzbekistan', 'Tashkent', 'Mirzo Ulugbek district, Buyuk Ipak Yoli street, house 137'),
(115, 'Uzbekistan', 'Tashkent', 'Mirabad district, Sarikul street, 99th house'),
(116, 'Uzbekistan', 'Tashkent', 'Almazor district, Chimboy street, 8/1 house'),
(117, 'Uzbekistan', 'Tashkent', '5th house, Sheikhontohur district, Tashkent city (Tashkent City)'),
(118, 'Uzbekistan', 'Tashkent', '131st house, Tashkent city'),
(119, 'Uzbekistan', 'Tashkent', '2nd district, Koyliq district, Mirabad district, Tashkent'),
(120, 'Uzbekistan', 'Tashkent', 'Mirzo-Ulugbek district, Karasuv district, 3rd daha, 14'),
(121, 'Uzbekistan', 'Tashkent', 'Chilonzor district, Chilonzor district, district C, 5th house'),
(122, 'Uzbekistan', 'Tashkent', 'Uchtepa district, Chilonzor district, 25th district, 20th house'),
(123, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Tashkent city'),
(124, 'Uzbekistan', 'Tashkent', 'Yashnabad district, Mukhtar Ashrafiy, 1st house'),
(125, 'Austria', 'Vienna', 'Stephansplatz 1, 1010 Vienna'),
(126, 'Azerbaijan', 'Baku', 'Neftchilar Avenue 5, Baku'),
(127, 'Belarus', 'Minsk', 'Independence Avenue 11, Minsk'),
(128, 'Belgium', 'Brussels', 'Grand Place, 1000 Brussels'),
(129, 'Canada', 'Ottawa', 'Wellington Street 111, Ottawa'),
(130, 'China', 'Beijing', 'Tiananmen Square, Beijing'),
(131, 'Czech Republic', 'Prague', 'Charles Bridge, 118 00 Prague'),
(132, 'Denmark', 'Copenhagen', 'Nyhavn 1, 1051 Copenhagen'),
(133, 'Egypt', 'Cairo', 'Tahrir Square, Cairo'),
(134, 'Finland', 'Helsinki', 'Senate Square, 00170 Helsinki'),
(135, 'France', 'Paris', 'Eiffel Tower, 75007 Paris'),
(136, 'Georgia', 'Tbilisi', 'Rustaveli Avenue 2, Tbilisi'),
(137, 'Germany', 'Berlin', 'Brandenburg Gate, 10117 Berlin'),
(138, 'Greece', 'Athens', 'Acropolis, Athens'),
(139, 'Hungary', 'Budapest', 'Buda Castle, 1014 Budapest'),
(140, 'Ireland', 'Dublin', 'Grafton Street, Dublin'),
(141, 'Italy', 'Rome', 'Colosseum, 00184 Rome'),
(142, 'Japan', 'Tokyo', 'Tokyo Tower, Tokyo'),
(143, 'Kazakhstan', 'Nur-Sultan', 'Baiterek Tower, Nur-Sultan'),
(144, 'Kyrgyzstan', 'Bishkek', 'Ala-Too Square, Bishkek'),
(145, 'Moldova', 'Chisinau', 'Stephen the Great Monument, Chisinau'),
(146, 'Netherlands', 'Amsterdam', 'Dam Square, 1012 JS Amsterdam'),
(147, 'Norway', 'Oslo', 'Karl Johans gate 1, 0154 Oslo'),
(148, 'Poland', 'Warsaw', 'Warsaw Old Town, Warsaw'),
(149, 'Portugal', 'Lisbon', 'Belem Tower, 1400-038 Lisbon'),
(150, 'Qatar', 'Doha', 'Corniche Street, Doha'),
(151, 'Russia', 'Moscow', 'Red Square, 109012 Moscow'),
(152, 'Saudi Arabia', 'Riyadh', 'Kingdom Centre, Riyadh'),
(153, 'Slovakia', 'Bratislava', 'Bratislava Castle, 811 06 Bratislava'),
(154, 'South Korea', 'Seoul', 'Gyeongbokgung Palace, Seoul'),
(155, 'Spain', 'Madrid', 'Puerta del Sol, 28013 Madrid'),
(156, 'Sweden', 'Stockholm', 'Stockholm Palace, 111 30 Stockholm'),
(157, 'Switzerland', 'Bern', 'Zytglogge, 3011 Bern'),
(158, 'Tajikistan', 'Dushanbe', 'National Museum of Tajikistan, Dushanbe'),
(159, 'Turkey', 'Ankara', 'Ataturk Boulevard 6, Ankara'),
(160, 'Turkmenistan', 'Ashgabat', 'Independence Monument, Ashgabat'),
(161, 'United Arab Emirates', 'Abu Dhabi', 'Sheikh Zayed Grand Mosque, Abu Dhabi'),
(162, 'United Kingdom', 'London', 'Buckingham Palace, SW1A 1AA London'),
(163, 'USA', 'Washington D.C.', 'The White House, Washington D.C.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `post_office`
--
ALTER TABLE `post_office`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `post_office`
--
ALTER TABLE `post_office`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
