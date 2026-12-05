-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2026 at 03:20 PM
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
-- Database: `nasugbu_aquatica`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1 CHECK (`quantity` > 0),
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `user_id`, `product_id`, `quantity`, `added_at`) VALUES
(8, 4, 1, 10, '2026-12-03 13:44:53');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `icon` varchar(50) NOT NULL DEFAULT 'bi-tag',
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `icon`, `description`, `created_at`) VALUES
(1, 'Fish', 'bi-tag', 'Healthy, tank-bred freshwater fish', '2026-12-02 04:30:58'),
(2, 'Fish Tank', 'bi-tag', NULL, '2026-12-02 05:38:08'),
(3, 'Water Plants', 'bi-tag', NULL, '2026-12-03 15:13:17'),
(5, 'Fish Foods', 'bi-tag', NULL, '2026-12-03 15:13:37'),
(6, 'Peripherals', 'bi-tag', NULL, '2026-12-03 15:13:50'),
(7, 'Others', 'bi-tag', NULL, '2026-12-03 15:13:55');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `name`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(3, 3, 'Symhond J Jonson', '092128362578', NULL, '2026-12-01 15:42:45', '2026-12-01 15:42:45'),
(4, 4, 'justin dellupac', '092565185711', NULL, '2026-12-02 01:38:27', '2026-12-02 01:38:27'),
(5, 6, 'j', '09999999999', 'there', '2026-12-02 06:03:45', '2026-12-04 06:46:44');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_code` varchar(20) NOT NULL,
  `customer_id` int(10) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_phone` varchar(20) NOT NULL,
  `delivery_address` varchar(255) DEFAULT NULL,
  `fulfillment_type` enum('Pickup','Delivery') NOT NULL DEFAULT 'Pickup',
  `order_note` text DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `delivery_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `payment_method` enum('Cash on Delivery','Cash on Pickup') NOT NULL DEFAULT 'Cash on Delivery',
  `payment_status` enum('Unpaid','Paid') NOT NULL DEFAULT 'Unpaid',
  `order_status` enum('Pending','Processing','Ready','Completed','Cancelled') NOT NULL DEFAULT 'Pending',
  `cancellation_request_status` enum('None','Requested','Rejected','Approved') NOT NULL DEFAULT 'None',
  `cancellation_requested_at` datetime DEFAULT NULL,
  `cancellation_resolved_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `customer_id`, `customer_name`, `customer_phone`, `delivery_address`, `fulfillment_type`, `order_note`, `subtotal`, `delivery_fee`, `total`, `payment_method`, `payment_status`, `order_status`, `cancellation_request_status`, `cancellation_requested_at`, `cancellation_resolved_at`, `created_at`, `updated_at`) VALUES
(1, 'NA-C3992C774706', 4, 'justin dellupac', '092565185711', 'sa tabing ilog sa kantoo singko sa kalawakan', 'Delivery', NULL, 300.00, 50.00, 350.00, 'Cash on Delivery', 'Paid', 'Completed', 'None', NULL, NULL, '2026-12-02 08:33:49', '2026-12-02 08:47:45'),
(2, 'NA-C8503B1AB0D9', 4, 'justin dellupac', '092565185711', NULL, 'Pickup', NULL, 750.00, 0.00, 750.00, 'Cash on Pickup', 'Unpaid', 'Cancelled', 'None', NULL, NULL, '2026-12-02 08:51:23', '2026-12-05 13:30:53'),
(3, 'NA-E9D56FA7A82E', 4, 'justin dellupac', '092565185711', NULL, 'Pickup', NULL, 1500.00, 0.00, 1500.00, 'Cash on Pickup', 'Paid', 'Completed', 'None', NULL, NULL, '2026-12-02 08:53:46', '2026-12-05 13:30:53'),
(4, 'NA-59A23B0E17C5', 4, 'justin dellupac', '092565185711', 'sa tabing ilog sa kantoo singko sa kalawakan', 'Delivery', NULL, 150.00, 50.00, 200.00, 'Cash on Delivery', 'Unpaid', 'Pending', 'None', NULL, NULL, '2026-12-02 10:19:07', '2026-12-02 10:19:07'),
(5, 'NA-DEB758005F46', 5, 'j', '09999999999', 'there', 'Delivery', 'ye', 600.00, 50.00, 650.00, 'Cash on Delivery', 'Unpaid', 'Pending', 'None', NULL, NULL, '2026-12-04 06:46:44', '2026-12-04 06:46:44'),
(6, 'NA-01D182D0F2DB', 3, 'Symhond J Jonson', '092128362578', NULL, 'Pickup', NULL, 150.00, 0.00, 150.00, 'Cash on Pickup', 'Unpaid', 'Cancelled', 'Approved', '2026-12-04 16:05:05', '2026-12-04 16:06:32', '2026-12-04 08:04:59', '2026-12-05 13:30:53'),
(7, 'NA-08B73610CABC', 3, 'Symhond J Jonson', '092128362578', NULL, 'Pickup', NULL, 300.00, 0.00, 300.00, 'Cash on Pickup', 'Unpaid', 'Cancelled', 'Approved', '2026-12-04 22:25:01', '2026-12-04 22:26:03', '2026-12-04 14:24:51', '2026-12-05 13:30:53'),
(8, 'NA-80241911D0CA', 3, 'Symhond J Jonson', '092128362578', NULL, 'Pickup', 'TEST ORDER - authorized database write verification', 150.00, 0.00, 150.00, 'Cash on Pickup', 'Unpaid', 'Pending', 'None', NULL, NULL, '2026-12-05 13:44:09', '2026-12-05 13:44:09');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED DEFAULT NULL,
  `product_name` varchar(150) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL CHECK (`quantity` > 0),
  `line_total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `unit_price`, `quantity`, `line_total`) VALUES
(1, 1, 1, 'Royal Blue Half Moon Betta', 150.00, 2, 300.00),
(2, 2, 1, 'Royal Blue Half Moon Betta', 150.00, 5, 750.00),
(3, 3, 1, 'Royal Blue Half Moon Betta', 150.00, 10, 1500.00),
(4, 4, 1, 'Royal Blue Half Moon Betta', 150.00, 1, 150.00),
(5, 5, 1, 'Royal Blue Half Moon Betta', 150.00, 4, 600.00),
(6, 6, 1, 'Royal Blue Half Moon Betta', 150.00, 1, 150.00),
(7, 7, 1, 'Royal Blue Half Moon Betta', 150.00, 2, 300.00),
(8, 8, 1, 'Royal Blue Half Moon Betta', 150.00, 1, 150.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL CHECK (`price` >= 0),
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Royal Blue Half Moon Betta', NULL, 150.00, 2, 'assets/images/products/ab8001a89ded3ae0dd30423d05e7ffbe.jpg', 'Active', '2026-12-02 04:33:48', '2026-12-05 13:44:09');

-- --------------------------------------------------------

--
-- Table structure for table `temperature_data`
--

CREATE TABLE `temperature_data` (
  `id` int(11) NOT NULL,
  `temperature` decimal(5,2) DEFAULT NULL,
  `sensor_status` enum('Connected','Disconnected') DEFAULT 'Disconnected',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `temperature_data`
--

INSERT INTO `temperature_data` (`id`, `temperature`, `sensor_status`, `created_at`) VALUES
(1, 28.75, 'Connected', '2026-12-04 00:48:53'),
(2, 28.75, 'Connected', '2026-12-04 00:48:57'),
(3, 28.75, 'Connected', '2026-12-04 00:49:00'),
(4, 28.75, 'Connected', '2026-12-04 00:49:04'),
(5, 28.75, 'Connected', '2026-12-04 00:49:08'),
(6, 28.81, 'Connected', '2026-12-04 00:49:12'),
(7, 28.81, 'Connected', '2026-12-04 00:49:17'),
(8, 28.81, 'Connected', '2026-12-04 00:49:21'),
(9, 28.81, 'Connected', '2026-12-04 00:49:25'),
(10, 28.81, 'Connected', '2026-12-04 00:49:29'),
(11, 28.81, 'Connected', '2026-12-04 00:49:33'),
(12, 28.87, 'Connected', '2026-12-04 00:49:38'),
(13, 28.87, 'Connected', '2026-12-04 00:49:42'),
(14, 28.87, 'Connected', '2026-12-04 00:49:46'),
(15, 28.87, 'Connected', '2026-12-04 00:49:50'),
(16, 28.87, 'Connected', '2026-12-04 00:49:54'),
(17, 28.87, 'Connected', '2026-12-04 00:49:58'),
(18, 28.94, 'Connected', '2026-12-04 00:50:02'),
(19, 28.94, 'Connected', '2026-12-04 00:50:06'),
(20, 28.94, 'Connected', '2026-12-04 00:50:10'),
(21, 28.94, 'Connected', '2026-12-04 00:50:14'),
(22, 28.94, 'Connected', '2026-12-04 00:50:18'),
(23, 28.94, 'Connected', '2026-12-04 00:50:21'),
(24, 28.94, 'Connected', '2026-12-04 00:50:24'),
(25, 28.94, 'Connected', '2026-12-04 00:50:28'),
(26, 28.94, 'Connected', '2026-12-04 00:50:32'),
(27, 28.94, 'Connected', '2026-12-04 00:50:36'),
(28, 28.94, 'Connected', '2026-12-04 00:50:40'),
(29, 28.94, 'Connected', '2026-12-04 00:50:44'),
(30, 28.94, 'Connected', '2026-12-04 00:50:49'),
(31, 28.87, 'Connected', '2026-12-04 00:50:53'),
(32, 28.87, 'Connected', '2026-12-04 00:50:57'),
(33, 28.87, 'Connected', '2026-12-04 00:51:00'),
(34, 28.87, 'Connected', '2026-12-04 00:51:05'),
(35, 28.81, 'Connected', '2026-12-04 00:51:09'),
(36, 28.87, 'Connected', '2026-12-04 00:51:14'),
(37, 28.81, 'Connected', '2026-12-04 00:51:17'),
(38, 28.81, 'Connected', '2026-12-04 00:51:21'),
(39, 28.81, 'Connected', '2026-12-04 00:51:25'),
(40, 28.81, 'Connected', '2026-12-04 00:51:28'),
(41, 28.81, 'Connected', '2026-12-04 00:51:32'),
(42, 28.81, 'Connected', '2026-12-04 00:51:36'),
(43, 28.81, 'Connected', '2026-12-04 00:51:41'),
(44, 28.75, 'Connected', '2026-12-04 00:51:44'),
(45, 28.75, 'Connected', '2026-12-04 00:51:48'),
(46, 28.75, 'Connected', '2026-12-04 00:51:51'),
(47, 28.75, 'Connected', '2026-12-04 00:51:56'),
(48, 28.75, 'Connected', '2026-12-04 00:51:59'),
(49, 28.75, 'Connected', '2026-12-04 00:52:02'),
(50, 28.75, 'Connected', '2026-12-04 00:52:07'),
(51, 28.75, 'Connected', '2026-12-04 00:52:10'),
(52, 28.69, 'Connected', '2026-12-04 00:52:13'),
(53, 28.69, 'Connected', '2026-12-04 00:52:17'),
(54, 28.69, 'Connected', '2026-12-04 00:52:21'),
(55, 28.69, 'Connected', '2026-12-04 00:52:24'),
(56, 28.69, 'Connected', '2026-12-04 00:52:28'),
(57, 28.75, 'Connected', '2026-12-04 00:52:32'),
(58, 28.75, 'Connected', '2026-12-04 00:52:36'),
(59, 28.75, 'Connected', '2026-12-04 00:52:40'),
(60, 28.75, 'Connected', '2026-12-04 00:52:44'),
(61, 28.75, 'Connected', '2026-12-04 00:52:48'),
(62, 28.75, 'Connected', '2026-12-04 00:52:52'),
(63, 28.75, 'Connected', '2026-12-04 00:52:56'),
(64, 28.75, 'Connected', '2026-12-04 00:53:00'),
(65, 28.75, 'Connected', '2026-12-04 00:53:03'),
(66, 28.75, 'Connected', '2026-12-04 00:53:07'),
(67, 28.75, 'Connected', '2026-12-04 00:53:11');

-- --------------------------------------------------------

--
-- Table structure for table `turbidity_data`
--

CREATE TABLE `turbidity_data` (
  `id` int(11) NOT NULL,
  `raw_value` int(11) DEFAULT NULL,
  `voltage` decimal(5,2) DEFAULT NULL,
  `clarity_status` enum('Clear','Slightly Cloudy','Cloudy','Very Cloudy') DEFAULT NULL,
  `sensor_status` enum('Connected','Disconnected') NOT NULL DEFAULT 'Disconnected',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `turbidity_data`
--

INSERT INTO `turbidity_data` (`id`, `raw_value`, `voltage`, `clarity_status`, `sensor_status`, `created_at`) VALUES
(1, 1497, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:48:50'),
(2, 1502, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:48:54'),
(3, 1502, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:48:58'),
(4, 1498, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:49:02'),
(5, 1504, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:49:05'),
(6, 1504, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:49:09'),
(7, 1504, 1.35, 'Cloudy', 'Connected', '2026-12-04 00:49:13'),
(8, 1501, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:49:18'),
(9, 1532, 1.37, 'Slightly Cloudy', 'Connected', '2026-12-04 00:49:22'),
(10, 1518, 1.36, 'Slightly Cloudy', 'Connected', '2026-12-04 00:49:26'),
(11, 1523, 1.36, 'Slightly Cloudy', 'Connected', '2026-12-04 00:49:30'),
(12, 1521, 1.36, 'Slightly Cloudy', 'Connected', '2026-12-04 00:49:34'),
(13, 1514, 1.35, 'Cloudy', 'Connected', '2026-12-04 00:49:39'),
(14, 1517, 1.35, 'Cloudy', 'Connected', '2026-12-04 00:49:43'),
(15, 1512, 1.35, 'Cloudy', 'Connected', '2026-12-04 00:49:48'),
(16, 1511, 1.35, 'Cloudy', 'Connected', '2026-12-04 00:49:51'),
(17, 1489, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:49:56'),
(18, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:49:59'),
(19, 1496, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:04'),
(20, 1459, 1.31, 'Cloudy', 'Connected', '2026-12-04 00:50:07'),
(21, 1493, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:11'),
(22, 1493, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:15'),
(23, 1493, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:19'),
(24, 1493, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:22'),
(25, 1487, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:50:25'),
(26, 1491, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:30'),
(27, 1458, 1.31, 'Cloudy', 'Connected', '2026-12-04 00:50:33'),
(28, 1491, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:50:37'),
(29, 1493, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:50:41'),
(30, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:50:45'),
(31, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:50:49'),
(32, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:50:54'),
(33, 1492, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:50:58'),
(34, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:01'),
(35, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:06'),
(36, 1456, 1.31, 'Cloudy', 'Connected', '2026-12-04 00:51:11'),
(37, 1492, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:15'),
(38, 1481, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:18'),
(39, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:22'),
(40, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:25'),
(41, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:30'),
(42, 1457, 1.31, 'Cloudy', 'Connected', '2026-12-04 00:51:33'),
(43, 1487, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:38'),
(44, 1490, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:41'),
(45, 1490, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:45'),
(46, 1491, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:49'),
(47, 1485, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:52'),
(48, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:51:57'),
(49, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:00'),
(50, 1486, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:04'),
(51, 1489, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:08'),
(52, 1486, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:11'),
(53, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:15'),
(54, 1478, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:18'),
(55, 1486, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:22'),
(56, 1481, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:26'),
(57, 1456, 1.31, 'Cloudy', 'Connected', '2026-12-04 00:52:29'),
(58, 1486, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:33'),
(59, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:37'),
(60, 1454, 1.31, 'Cloudy', 'Connected', '2026-12-04 00:52:41'),
(61, 1485, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:45'),
(62, 1491, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:49'),
(63, 1487, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:53'),
(64, 1483, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:52:57'),
(65, 1490, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:53:00'),
(66, 1488, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:53:05'),
(67, 1486, 1.33, 'Cloudy', 'Connected', '2026-12-04 00:53:08'),
(68, 1491, 1.34, 'Cloudy', 'Connected', '2026-12-04 00:53:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','customer') NOT NULL DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `role`, `created_at`) VALUES
(3, 'saimon', 'symhondjonson@gmail.com', '$2y$12$LsSmv90/ql/q30UyRVWqBO/EQzQCK84olJr0GlEG.0UAYmkGdtk82', 'customer', '2026-12-01 15:42:45'),
(4, 'justin', 'kryss4@gmail.com', '$2y$12$x3Bernsl47csgARBb2q9y.8k5MXErnRUKLhjpeaM83TwYYQQkZRXS', 'customer', '2026-12-02 01:38:27'),
(5, 'high', 'admin@gmail.com', '$2y$12$EMt5uRxSSaHBYFoPO.LmJudTU4BzrDrtEh5XTohv2gIwX3VYQak7C', 'admin', '2026-12-02 03:00:19'),
(6, 'jus', '24-72294@g.batstate-u.edu.ph', '$2y$10$1PrYgfcs97KsJ5gVoc9sL.YKg.7KVTs2kgIu.9W/9pl5V/vz4kqRy', 'customer', '2026-12-02 06:03:45');

-- --------------------------------------------------------

--
-- Table structure for table `water_level_data`
--

CREATE TABLE `water_level_data` (
  `id` int(11) NOT NULL,
  `distance` decimal(10,2) DEFAULT NULL,
  `water_level` decimal(10,2) DEFAULT NULL,
  `percentage` decimal(5,2) DEFAULT NULL,
  `sensor_status` enum('Connected','Disconnected') DEFAULT 'Disconnected',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `water_level_data`
--

INSERT INTO `water_level_data` (`id`, `distance`, `water_level`, `percentage`, `sensor_status`, `created_at`) VALUES
(1, 75.58, 24.42, 24.42, 'Connected', '2026-12-04 00:48:51'),
(2, 75.10, 24.90, 24.90, 'Connected', '2026-12-04 00:48:55'),
(3, 74.35, 25.65, 25.65, 'Connected', '2026-12-04 00:48:59'),
(4, 74.36, 25.64, 25.64, 'Connected', '2026-12-04 00:49:02'),
(5, 75.20, 24.80, 24.80, 'Connected', '2026-12-04 00:49:06'),
(6, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:49:11'),
(7, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:49:14'),
(8, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:49:19'),
(9, 75.20, 24.80, 24.80, 'Connected', '2026-12-04 00:49:23'),
(10, 75.20, 24.80, 24.80, 'Connected', '2026-12-04 00:49:27'),
(11, 75.67, 24.33, 24.33, 'Connected', '2026-12-04 00:49:32'),
(12, 75.68, 24.32, 24.32, 'Connected', '2026-12-04 00:49:36'),
(13, 4.97, 95.03, 95.03, 'Connected', '2026-12-04 00:49:40'),
(14, 3.91, 96.09, 96.09, 'Connected', '2026-12-04 00:49:44'),
(15, 3.55, 96.45, 96.45, 'Connected', '2026-12-04 00:49:48'),
(16, 3.55, 96.45, 96.45, 'Connected', '2026-12-04 00:49:52'),
(17, 13.53, 86.47, 86.47, 'Connected', '2026-12-04 00:49:57'),
(18, 74.36, 25.64, 25.64, 'Connected', '2026-12-04 00:50:00'),
(19, 75.22, 24.78, 24.78, 'Connected', '2026-12-04 00:50:04'),
(20, 75.20, 24.80, 24.80, 'Connected', '2026-12-04 00:50:08'),
(21, 75.67, 24.33, 24.33, 'Connected', '2026-12-04 00:50:12'),
(22, 75.17, 24.83, 24.83, 'Connected', '2026-12-04 00:50:16'),
(23, 75.19, 24.81, 24.81, 'Connected', '2026-12-04 00:50:19'),
(24, 75.19, 24.81, 24.81, 'Connected', '2026-12-04 00:50:23'),
(25, 75.27, 24.73, 24.73, 'Connected', '2026-12-04 00:50:26'),
(26, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:50:30'),
(27, 75.31, 24.69, 24.69, 'Connected', '2026-12-04 00:50:34'),
(28, 74.81, 25.19, 25.19, 'Connected', '2026-12-04 00:50:37'),
(29, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:50:42'),
(30, 75.29, 24.71, 24.71, 'Connected', '2026-12-04 00:50:47'),
(31, 75.67, 24.33, 24.33, 'Connected', '2026-12-04 00:50:52'),
(32, 74.79, 25.21, 25.21, 'Connected', '2026-12-04 00:50:55'),
(33, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:50:59'),
(34, 75.29, 24.71, 24.71, 'Connected', '2026-12-04 00:51:03'),
(35, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:51:07'),
(36, 74.84, 25.16, 25.16, 'Connected', '2026-12-04 00:51:12'),
(37, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:51:16'),
(38, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:51:20'),
(39, 75.27, 24.73, 24.73, 'Connected', '2026-12-04 00:51:23'),
(40, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:51:26'),
(41, 75.29, 24.71, 24.71, 'Connected', '2026-12-04 00:51:30'),
(42, 75.19, 24.81, 24.81, 'Connected', '2026-12-04 00:51:34'),
(43, 75.65, 24.35, 24.35, 'Connected', '2026-12-04 00:51:39'),
(44, 75.29, 24.71, 24.71, 'Connected', '2026-12-04 00:51:42'),
(45, 75.29, 24.71, 24.71, 'Connected', '2026-12-04 00:51:46'),
(46, 75.29, 24.71, 24.71, 'Connected', '2026-12-04 00:51:50'),
(47, 74.79, 25.21, 25.21, 'Connected', '2026-12-04 00:51:53'),
(48, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:51:57'),
(49, 75.20, 24.80, 24.80, 'Connected', '2026-12-04 00:52:01'),
(50, 74.83, 25.17, 25.17, 'Connected', '2026-12-04 00:52:04'),
(51, 74.81, 25.19, 25.19, 'Connected', '2026-12-04 00:52:08'),
(52, 74.81, 25.19, 25.19, 'Connected', '2026-12-04 00:52:12'),
(53, 75.20, 24.80, 24.80, 'Connected', '2026-12-04 00:52:15'),
(54, 25.50, 74.50, 74.50, 'Connected', '2026-12-04 00:52:19'),
(55, 26.34, 73.66, 73.66, 'Connected', '2026-12-04 00:52:23'),
(56, 76.13, 23.87, 23.87, 'Connected', '2026-12-04 00:52:26'),
(57, 76.04, 23.96, 23.96, 'Connected', '2026-12-04 00:52:30'),
(58, 76.04, 23.96, 23.96, 'Connected', '2026-12-04 00:52:34'),
(59, 76.51, 23.49, 23.49, 'Connected', '2026-12-04 00:52:38'),
(60, 75.67, 24.33, 24.33, 'Connected', '2026-12-04 00:52:42'),
(61, 25.78, 74.22, 74.22, 'Connected', '2026-12-04 00:52:46'),
(62, 76.61, 23.39, 23.39, 'Connected', '2026-12-04 00:52:50'),
(63, 76.52, 23.48, 23.48, 'Connected', '2026-12-04 00:52:54'),
(64, 76.06, 23.94, 23.94, 'Connected', '2026-12-04 00:52:58'),
(65, 76.88, 23.12, 23.12, 'Connected', '2026-12-04 00:53:01'),
(66, 28.16, 71.84, 71.84, 'Connected', '2026-12-04 00:53:05'),
(67, 77.74, 22.26, 22.26, 'Connected', '2026-12-04 00:53:09'),
(68, 76.04, 23.96, 23.96, 'Connected', '2026-12-04 00:53:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cart_user_product` (`user_id`,`product_id`),
  ADD KEY `fk_cart_product` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_code` (`order_code`),
  ADD KEY `idx_orders_customer` (`customer_id`),
  ADD KEY `idx_orders_status` (`order_status`),
  ADD KEY `idx_orders_created` (`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_items_product` (`product_id`),
  ADD KEY `idx_items_order` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_products_category` (`category_id`),
  ADD KEY `idx_products_status` (`status`);

--
-- Indexes for table `temperature_data`
--
ALTER TABLE `temperature_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `turbidity_data`
--
ALTER TABLE `turbidity_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `water_level_data`
--
ALTER TABLE `water_level_data`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `temperature_data`
--
ALTER TABLE `temperature_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `turbidity_data`
--
ALTER TABLE `turbidity_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `water_level_data`
--
ALTER TABLE `water_level_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `fk_customers_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
