-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 16 مايو 2026 الساعة 20:19
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `is_active`) VALUES
(1, 'Telefon', 'Akıllı telefonlar ve aksesuarları', 1),
(2, 'Bilgisayar', 'Laptop, masaüstü ve bileşenler', 1),
(3, 'Aksesuar', 'Elektronik aksesuarlar', 1),
(4, 'Kitap', 'Her türlü kitap ve yayın', 1),
(5, 'Giyim', 'Erkek, kadın ve çocuk giyim', 1);

-- --------------------------------------------------------

--
-- بنية الجدول `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Beklemede','Hazırlanıyor','Kargoya Verildi','Tamamlandı','İptal Edildi') DEFAULT 'Beklemede'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_date`, `total_amount`, `status`) VALUES
(1, 2, '2025-05-01 07:30:00', 43999.98, 'Tamamlandı'),
(2, 2, '2025-05-10 11:20:00', 8999.99, 'Kargoya Verildi'),
(3, 3, '2025-05-12 06:15:00', 64999.99, 'Hazırlanıyor'),
(4, 2, '2026-05-16 17:25:45', 122599.93, 'Beklemede');

-- --------------------------------------------------------

--
-- بنية الجدول `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`, `subtotal`) VALUES
(1, 1, 1, 1, 54999.99, 54999.99),
(2, 1, 9, 1, 3499.99, 3499.99),
(3, 2, 7, 1, 8999.99, 8999.99),
(4, 3, 5, 1, 64999.99, 64999.99),
(5, 4, 1, 1, 54999.99, 54999.99),
(6, 4, 2, 1, 34999.99, 34999.99),
(7, 4, 7, 2, 8999.99, 17999.98),
(8, 4, 8, 1, 12999.99, 12999.99),
(9, 4, 10, 1, 299.99, 299.99),
(10, 4, 12, 1, 1299.99, 1299.99);

-- --------------------------------------------------------

--
-- بنية الجدول `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `image_url` varchar(500) DEFAULT 'images/default-product.jpg',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image_url`, `is_active`, `created_at`) VALUES
(1, 1, 'iPhone 15 Pro', 'Apple iPhone 15 Pro 256GB Titanium - A17 Pro çip, Pro kamera sistemi', 54999.99, 14, 'images/iphone15.jpg', 1, '2026-05-16 14:29:32'),
(2, 1, 'Samsung Galaxy S24', 'Samsung Galaxy S24 128GB - Snapdragon 8 Gen 3, 50MP kamera', 34999.99, 19, 'images/s24.jpg', 1, '2026-05-16 14:29:32'),
(3, 1, 'Xiaomi 14', 'Xiaomi 14 256GB - Leica kamera, 90W şarj', 24999.99, 10, 'images/xiaomi14.jpg', 1, '2026-05-16 14:29:32'),
(4, 2, 'MacBook Pro M3', 'Apple MacBook Pro 14\" M3 Pro - 18GB RAM, 512GB SSD', 89999.99, 8, 'images/macbook.jpg', 1, '2026-05-16 14:29:32'),
(5, 2, 'Dell XPS 15', 'Dell XPS 15 - Intel Core i7, 16GB RAM, 512GB SSD, OLED 4K', 64999.99, 5, 'images/dellxps.jpg', 1, '2026-05-16 14:29:32'),
(6, 2, 'ASUS ROG Zephyrus', 'ASUS ROG Zephyrus G14 - Ryzen 9, RTX 4060, 16GB RAM', 49999.99, 12, 'images/asus.jpg', 1, '2026-05-16 14:29:32'),
(7, 3, 'AirPods Pro 2', 'Apple AirPods Pro 2. Nesil - Aktif Gürültü Engelleme, USB-C', 8999.99, 28, 'images/airpods.jpg', 1, '2026-05-16 14:29:32'),
(8, 3, 'Samsung Galaxy Watch 6', 'Samsung Galaxy Watch 6 Classic 47mm - Sağlık takibi, GPS', 12999.99, 17, 'images/watch6.jpg', 1, '2026-05-16 14:29:32'),
(9, 3, 'Logitech MX Master 3', 'Logitech MX Master 3S - Kablosuz, ergonomik, 8K DPI', 3499.99, 25, 'images/logitech.jpg', 1, '2026-05-16 14:29:32'),
(10, 4, 'Clean Code', 'Robert C. Martin - Yazılım Geliştirme Sanatı (Türkçe)', 299.99, 49, 'images/cleancode.jpg', 1, '2026-05-16 14:29:32'),
(11, 4, 'Yapay Zeka ve Geleceğimiz', 'Yapay zekanın toplumsal etkisi üzerine kapsamlı bir inceleme', 189.99, 35, 'images/aibook.jpg', 1, '2026-05-16 14:29:32'),
(12, 5, 'Kışlık Mont', 'Su geçirmez, rüzgar geçirmez outdoor mont - S, M, L, XL bedenler', 1299.99, 39, 'images/mont.jpg', 1, '2026-05-16 14:29:32'),
(13, 5, 'Spor Ayakkabı', 'Nike Air Max 270 - Koşu ve günlük kullanım, 38-45 numara', 2499.99, 0, 'images/sneaker.jpg', 1, '2026-05-16 14:29:32');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('customer','admin') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `phone`, `address`, `role`, `created_at`) VALUES
(1, 'Admin Kullanıcı', 'admin@ecommerce.com', '0192023a7bbd73250516f069df18b500', '05001234567', 'Yönetim Adresi', 'admin', '2026-05-16 14:29:32'),
(2, 'Ahmet Yılmaz', 'ahmet@example.com', '5f4dcc3b5aa765d61d8327deb882cf99', '05321234567', 'Kadıköy, İstanbul', 'customer', '2026-05-16 14:29:32'),
(3, 'Fatma Kaya', 'fatma@example.com', '5f4dcc3b5aa765d61d8327deb882cf99', '05421234567', 'Çankaya, Ankara', 'customer', '2026-05-16 14:29:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- قيود الجداول `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
