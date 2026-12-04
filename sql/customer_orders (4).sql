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
-- Table structure for table `customer orders`
--

CREATE TABLE `customer_orders` (
  `Order_no.` int(30) NOT NULL,
  `Customer_firstname` varchar(50) NOT NULL,
  `Customer_lastname` varchar(50) NOT NULL,
  `Prod_id` int(10) NOT NULL,
  `Prod_name` varchar(50) NOT NULL,
  `Platform` varchar(50) NOT NULL,
  `U_price` int(10) NOT NULL,
  `U_quantity` int(4) NOT NULL,
  `Total_price` int(10) NOT NULL,
  `Time` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer orders`
--

INSERT INTO `customer_orders` (`Order_no.`, `Customer_firstname`, `Customer_lastname`, `Prod_id`, `Prod_name`, `Platform`, `U_price`, `U_quantity`, `Total_price`, `Time`) VALUES
(1254876581, 'Super', 'Mario', 1, 'animal crossing new horizons', 'Nintendo Switch', 2595, 1, 2595, '9:30 AM'),
(1235647832, 'Maria', 'Vince', 2, 'astro bot', 'PlayStation 5', 3899, 1, 3899, '12:30 PM');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
