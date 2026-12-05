-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 07:13 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

USE glhf;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gamespot`
--

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `Prod_id` int(10) NOT NULL,
  `Prod_name` varchar(50) NOT NULL,
  `Platform` varchar(50) DEFAULT NULL,
  `Stock_no` int(10) NOT NULL,
  `U_price` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='for Inventory management';

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Prod_id`, `Prod_name`, `Platform`, `Stock_no`, `U_price`) VALUES
(1, 'animal crossing new horizons', 'Nintendo Switch', 5, 2595),
(2, 'astro bot', 'PlayStation 5', 4, 3899),
(3, 'bayonetta 3', 'Nintendo Switch', 6, 2495),
(4, 'diablo 4', 'PlayStation 5', 12, 2095),
(5, 'fire emblem fortune s weave', 'Nintendo Switch 2', 15, 4395),
(6, 'ghost of yotei', 'PlayStation 5', 16, 3385),
(7, 'Grand Theft Auto 6', 'PlayStation 5', 10, 4990),
(8, 'hyrule warriors age of imprisonment', 'Nintendo Switch 2', 6, 3995),
(9, 'kirby air riders', 'Nintendo Switch 2', 8, 3995),
(10, 'lollipop chainsaw repop', 'PlayStation 5', 7, 2050),
(11, 'mario kart 8 deluxe', 'Nintendo Switch', 23, 2550),
(12, 'pikmin 4', 'Nintendo Switch', 21, 2495),
(13, 'pokemon scarlet', 'Nintendo Switch', 34, 2495),
(14, 'pokemon pokopia', 'Nintendo Switch 2', 43, 3850),
(15, 'spiderman 2', 'PlayStation 5', 36, 3490),
(16, 'splatoon raiders', 'Nintendo Switch 2', 12, 3595),
(17, 'nintendo switch sports resort', 'Nintendo Switch 2', 14, 3395),
(18, 'tomodachi life living the dream', 'Nintendo Switch', 21, 2795),
(19, 'until dawn', 'PlayStation 5', 32, 2990),
(20, 'the legend of zelda ocarina of time', 'Nintendo Switch 2', 12, 4295),
(21, 'the legend of zelda tears of the kingdom', 'Nintendo Switch', 25, 2795);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
