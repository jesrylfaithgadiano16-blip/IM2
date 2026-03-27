-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 19, 2026 at 10:21 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `socmed_gadianoc`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `aid` int(11) NOT NULL,
  `email` varchar(128) NOT NULL,
  `firstname` varchar(128) NOT NULL,
  `lastname` varchar(128) NOT NULL,
  `password` varchar(512) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`aid`, `email`, `firstname`, `lastname`, `password`) VALUES
(1, 'jes@gmail.com', 'jes', 'ryl', 'jes'),
(2, 'lor@gmail.com', 'pas', 'alexa', '2345'),
(3, 'rhylle@gmail.com', 'rhylle', 'esdrelon', '45667'),
(4, 'Jesryl@gmail.com', 'Jesryl', 'gadiano', '12345`'),
(5, '', '', '', ''),
(6, 'aliah@gmail.com', 'aliah', 'mahinay', '123245'),
(7, 'Jesryl@gmail.com', 'Jesrytl', 'Gadiano', '12345'),
(8, '', '', '', ''),
(9, 'Jesryl@gmail.com', 'Jesryl', 'Gadiano', '12345'),
(10, '', '', '', ''),
(11, '', '', '', ''),
(12, 'Jesryl@gmail.com', 'Jesryl', 'Gadiano', '12345'),
(13, '', '', '', ''),
(14, 'Jesryl01@gmail.com', 'Faith', 'Cano', '2345'),
(15, '', '', '', ''),
(17, 'Jesryl@gmail.com', 'Jesryl', 'Gadiano', '12345'),
(18, '', '', '', ''),
(19, 'jesrylfaith@gmail.com', 'Jesryl Faith', 'Gadiano', '123j'),
(26, '', '', '', ''),
(27, '', '', '', ''),
(29, 'jesrylfaith@gmail.com', 'Jesryl Faith', 'Gadiano', '123j'),
(32, '', '', '', ''),
(33, '', '', '', ''),
(34, 'jesrylfaith@gmail.com', 'Jesryl Faith', 'Gadiano', '12345j'),
(35, 'jesrylfaith@gmail.com', 'Jesryl Faith', 'Gadiano', '12345j'),
(36, '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `pid` int(11) NOT NULL,
  `aid` int(11) NOT NULL,
  `post_text` text NOT NULL,
  `post_date` date NOT NULL,
  `post_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`pid`, `aid`, `post_text`, `post_date`, `post_time`) VALUES
(1, 19, 'hi', '2026-02-27', '12:11:36'),
(2, 14, '', '2026-03-06', '12:12:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`pid`),
  ADD KEY `aid` (`aid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account`
--
ALTER TABLE `account`
  MODIFY `aid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `pid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `post`
--
ALTER TABLE `post`
  ADD CONSTRAINT `post_ibfk_1` FOREIGN KEY (`aid`) REFERENCES `account` (`aid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
