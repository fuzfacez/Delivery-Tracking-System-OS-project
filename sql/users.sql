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
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `phoneNumber` varchar(50) NOT NULL,
  `FullName` varchar(50) NOT NULL,
  `passwrd` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `recORsend` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `identificator` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`phoneNumber`, `FullName`, `passwrd`, `recORsend`, `identificator`) VALUES
('+82 10 4567 8901', 'Sarah Becker', '98765401', 'receiver', 1),
('+7 718 890 12 34', 'Mason Taylor', '45678901', 'receiver', 2),
('+998982345678', 'Mason Taylor', '78906543', 'receiver', 3),
('+39 323 456 7890', 'Maria Volkova', 'uvwx5678', 'receiver', 4),
('+82 10 1234 5678', 'Lily Chang', '23456789', 'receiver', 5),
('+7 718 890 12 34', 'Felix Keller', 'wxyz7890', 'receiver', 6),
('+7 903 345 67 89', 'Moritz Schulz', '21098765', 'receiver', 7),
('+7 903 345 67 89', 'Isabella Wong', '89056712', 'sender', 8),
('+7 711 123 45 67', 'Kim Taehyun', 'ijkl5678', 'receiver', 9),
('+49 151 1234 5678', 'Sergei Popov', '45670123', 'sender', 10),
('+49 157 7890 1234', 'Maximilian Müller', 'ghij9012', 'sender', 11),
('+998970123456', 'Noah Martinez', 'yzab9012', 'receiver', 12),
('+7 713 345 67 89', 'Kang Minwoo', 'klmn1234', 'receiver', 13),
('+1 203 555 0303', 'Elijah Williams', '89032176', 'receiver', 14),
('+39 326 789 0123', 'Sophia Wagner', 'ghij7890', 'receiver', 15),
('+49 153 3456 7890', 'Gabriel Foster', 'efgh3456', 'sender', 16),
('+998969012345', 'Johanna Richter', 'efgh9012', 'sender', 17),
('+7 907 789 01 23', 'Grace Robinson', 'ijkl5678', 'receiver', 18),
('+7 701 123 45 67', 'Andrei Sokolov', 'abcd7890', 'receiver', 19),
('+7 702 234 56 78', 'Mia Sullivan', '98765401', 'receiver', 20),
('+7 720 012 34 56', 'Zoe Mitchell', '89076123', 'receiver', 21),
('+49 157 7890 1234', 'Ava Harrison', '87654301', 'receiver', 22),
('+7 707 789 01 23', 'Aleksandr Ivanov', '21098765', 'sender', 23),
('+49 155 5678 9012', 'Park Jaehyun', 'efgh9012', 'receiver', 24),
('+39 328 901 2345', 'Maximilian Müller', 'efgh9012', 'receiver', 25),
('+7 717 789 01 23', 'Maximilian Müller', 'ijkl5678', 'sender', 26),
('+7 716 678 90 12', 'Jung Woosung', 'cdef5678', 'sender', 27),
('+1 201 555 0101', 'Irina Kovalenko', 'klmn5678', 'receiver', 28),
('+7 901 123 45 67', 'Zoe Mitchell', '65401278', 'receiver', 29),
('+7 713 345 67 89', 'Paul Hoffmann', '67890123', 'sender', 30),
('+49 152 2345 6789', 'Pavel Nikitin', 'klmn3456', 'receiver', 31),
('+7 712 234 56 78', 'Olivia Bennett', 'abcd1234', 'receiver', 32),
('+7 709 901 23 45', 'Timo Schuster', 'ghij9012', 'receiver', 33),
('+7 720 012 34 56', 'Lee Haeun', 'abcd1234', 'receiver', 34),
('+1 201 555 0101', 'Scarlett Reynolds', 'wxyz7890', 'sender', 35),
('+82 10 2345 6789', 'Mia Weber', 'ijkl7890', 'receiver', 36),
('+7 720 012 34 56', 'Natalia Orlova', 'abcd9012', 'receiver', 37),
('+82 10 9012 3456', 'Svetlana Volkova', '56781234', 'sender', 38),
('+998915678901', 'Song Jisoo', 'abcd7890', 'sender', 39),
('+7 701 123 45 67', 'Sophia Wagner', 'qrst5678', 'sender', 40),
('+82 10 2345 6789', 'Kim Taehyun', 'stuv1234', 'sender', 41),
('+998964567890', 'Zoe Mitchell', 'ijkl7890', 'sender', 42),
('+998915678901', 'Kim Taehyun', 'efgh9012', 'receiver', 43),
('+39 325 678 9012', 'Sophia Wagner', '34567890', 'receiver', 44),
('+49 151 1234 5678', 'Lee Joonho', 'mnop7890', 'sender', 45),
('+7 907 789 01 23', 'Paul Hoffmann', '87651234', 'receiver', 46),
('+998947890123', 'Sophia Wagner', 'opqr9012', 'receiver', 47),
('+7 720 012 34 56', 'Choi Yuna', '43219876', 'receiver', 48),
('+82 10 7890 1234', 'Mia Sullivan', 'cdef5678', 'sender', 49),
('+998926789012', 'Sophia Ramirez', '34567890', 'receiver', 50),
('+998969012345', 'Han Sooyeon', 'ghij7890', 'receiver', 51),
('+1 209 555 0909', 'Harper Jenkins', 'mnop1234', 'sender', 52),
('+49 154 4567 8901', 'Ekaterina Smirnova', 'klmn3456', 'receiver', 53),
('+1 204 555 0404', 'Lee Joonho', '87603421', 'receiver', 54),
('+82 10 8901 2345', 'Amelie Schneider', '65432109', 'sender', 55),
('+998915678901', 'Anton Vorobyov', 'efgh9012', 'sender', 56),
('+7 712 234 56 78', 'Johanna Richter', '89012345', 'sender', 57),
('+7 910 012 34 56', 'Caleb Rodriguez', '56782341', 'sender', 58),
('+39 325 678 9012', 'Jung Woosung', 'mnop1234', 'receiver', 59),
('+82 10 3456 7890', 'Logan Carter', 'abcd7890', 'receiver', 60),
('+998969012345', 'Emilia Braun', 'abcd9012', 'sender', 61),
('+39 321 234 5678', 'Andrei Sokolov', '89012345', 'sender', 62),
('+7 902 234 56 78', 'Choi Kyungsoo', 'efgh3456', 'sender', 63),
('+7 705 567 89 01', 'Laura Meier', '78906543', 'receiver', 64),
('+7 707 789 01 23', 'Aleksandr Ivanov', '12345678', 'sender', 65),
('+7 711 123 45 67', 'Baek Hyunwoo', 'mnop7890', 'receiver', 66),
('+82 10 8901 2345', 'Svetlana Volkova', 'ghij9012', 'receiver', 67),
('+49 152 2345 6789', 'Irina Kovalenko', '32109876', 'sender', 68),
('+7 720 012 34 56', 'Maria Volkova', '65432109', 'sender', 69),
('+7 705 567 89 01', 'Natalia Orlova', '23456789', 'sender', 70),
('+39 323 456 7890', 'Mia Sullivan', '87653421', 'receiver', 71),
('+39 323 456 7890', 'Gabriel Foster', 'mnop9012', 'receiver', 72),
('+39 320 123 4567', 'Choi Yuna', 'abcd5678', 'sender', 73),
('+39 328 901 2345', 'David Lehmann', '12309876', 'receiver', 74),
('+998936789012', 'Choi Yuna', '10987654', 'receiver', 75),
('+1 203 555 0303', 'Elena Fedorova', '34567812', 'sender', 76),
('+49 154 4567 8901', 'Lee Nari', '34567890', 'sender', 77),
('+7 716 678 90 12', 'Noah Schmitt', '43210987', 'receiver', 78),
('+1 202 555 0202', 'David Lehmann', '32109876', 'sender', 79),
('+39 327 890 1234', 'Anastasia Kuznetsova', 'cdef3456', 'receiver', 80),
('+82 10 4567 8901', 'Zoe Mitchell', '12356789', 'sender', 81),
('+82 10 7890 1234', 'Grace Robinson', '67890123', 'receiver', 82),
('+82 10 2345 6789', 'Vladislav Kozlov', 'wxyz3456', 'sender', 83),
('+7 708 890 12 34', 'Olga Romanova', 'abcd1234', 'sender', 84),
('+7 710 012 34 56', 'Mia Sullivan', '89076123', 'sender', 85),
('+998973456789', 'Felix Keller', 'yzab9012', 'sender', 86),
('+1 205 555 0505', 'Kang Hayoung', 'opqr9012', 'sender', 87),
('+82 10 4567 8901', 'Paul Hoffmann', '87603421', 'receiver', 88),
('+1 208 555 0808', 'Ava Harrison', 'uvwx5678', 'receiver', 89),
('+998973456789', 'Yekaterina Petrova', 'mnop9012', 'sender', 90),
('+7 701 123 45 67', 'Aleksandr Ivanov', 'mnop7890', 'sender', 91),
('+998982345678', 'Kang Minwoo', '56781234', 'receiver', 92),
('+82 10 1234 5678', 'Leon Fischer', 'mnop9012', 'receiver', 93),
('+82 10 7890 1234', 'Xavier Thompson', 'ghij7890', 'sender', 94),
('+7 707 789 01 23', 'Baek Hyunwoo', '45678901', 'sender', 95),
('+39 329 012 3456', 'Mia Weber', '32109876', 'sender', 96),
('+998948901234', 'Harper Jenkins', 'cdef3456', 'receiver', 97),
('+49 156 6789 0123', 'Alexei Petrov', 'uvwx9012', 'receiver', 98),
('+39 320 123 4567', 'Johanna Richter', 'wxyz3456', 'receiver', 99),
('+39 325 678 9012', 'Moritz Schulz', '56782341', 'receiver', 100);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`identificator`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `identificator` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
