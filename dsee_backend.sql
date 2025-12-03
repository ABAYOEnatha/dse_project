-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2025 at 02:59 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dsee_backend`
--

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(11) NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `title`, `description`, `created_at`) VALUES
(1, 'Crop tops', 'Short T-shirts', '2025-12-03 10:24:18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Hafsa', 'hafsa@gmail.com', '$2b$10$jPrwRbMuou//ZIho/UgqGOGgEMjrgOQIOqI64qM9eAdYYY.PRMCdy', '2025-12-02 09:34:32'),
(2, 'Hanna', 'hanna@gmail.com', '$2b$10$sL/DweRVbX5jeKIdeS8sUOXEQsyca8Uu8cpLNX.zJmEZsCy1Jg1xe', '2025-12-02 09:38:46'),
(3, 'Hawa', 'hawa@gmail.com', '$2b$10$5UvNg19SyCzGpxz4zz5AnOXBFf0YdU3Dr32/xcS8mOvhRe9kAANfS', '2025-12-02 09:45:03'),
(4, 'Kara', 'kara@gmail.com', '$2b$10$LvLWhTwPkqK6lfcspO1R6eaTdGVf/b9OcySYKlGTl3b22NW.ZqbQ.', '2025-12-02 09:50:43'),
(5, 'Karangwa', 'karangwa@gmail.com', '$2b$10$cLBskoodSyYjV7C/Xv8pEOw.B6UDTY97EHSYfcAu6HaiWfiJRXlaa', '2025-12-02 13:03:46'),
(8, NULL, 'mara@gmail.com', '$2b$10$.UU33OSfE4y3toaP/hdv2ObRQvfhca4N.Nu/QIaOFInt4b2P5Tjv.', '2025-12-03 10:03:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
