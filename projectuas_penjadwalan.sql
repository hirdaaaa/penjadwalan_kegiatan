-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 08, 2026 at 09:54 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `projectuas_penjadwalan`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetActivitiesByDate` (IN `input_date` DATE)   BEGIN
    SELECT 
        a.id,
        a.title,
        a.description,
        c.name as category_name,
        c.color as category_color,
        a.activity_date,
        a.start_time,
        a.end_time,
        a.priority,
        a.status,
        a.reminder,
        u.full_name as created_by_name
    FROM `activities` a
    LEFT JOIN `categories` c ON a.category_id = c.id
    LEFT JOIN `users` u ON a.created_by = u.id
    WHERE a.activity_date = input_date
    ORDER BY a.start_time ASC;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `activity_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `priority` enum('low','medium','high') DEFAULT 'medium',
  `status` enum('pending','in_progress','completed','cancelled') DEFAULT 'pending',
  `reminder` tinyint(1) DEFAULT 0,
  `reminder_minutes` int(11) DEFAULT 30,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `title`, `description`, `category_id`, `activity_date`, `start_time`, `end_time`, `priority`, `status`, `reminder`, `reminder_minutes`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Meeting Proyek UAS', 'Presentasi aplikasi penjadwalan kepada dosen pengampu', 7, '2026-01-09', '09:00:00', '11:30:00', 'high', 'pending', 0, 30, 1, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(2, 'Belajar Kotlin Programming', 'Mempelajari konsep OOP, collection, dan database di Kotlin', 3, '2026-01-08', '14:00:00', '16:00:00', 'medium', 'in_progress', 0, 30, 2, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(3, 'Gym Session', 'Latihan cardio 30 menit dan angkat beban 45 menit', 6, '2026-01-10', '18:00:00', '19:30:00', 'low', 'pending', 0, 30, 2, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(4, 'Rapat Tim Development', 'Review progress sprint dan planning minggu depan', 7, '2026-01-09', '13:00:00', '14:30:00', 'medium', 'pending', 0, 30, 1, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(5, 'Nonton Film di Bioskop', 'Menonton film terbaru bersama teman', 5, '2026-01-11', '19:00:00', '21:30:00', 'low', 'pending', 0, 30, 2, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(6, 'Konsultasi Dokter', 'Check-up rutin 6 bulan sekali', 4, '2026-01-13', '10:00:00', '11:00:00', 'medium', 'pending', 0, 30, 3, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(7, 'Submit Tugas Akhir', 'Submit bab 4 dan 5 skripsi', 3, '2026-01-15', '23:59:00', '23:59:00', 'high', 'pending', 0, 30, 1, '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(8, 'Family Gathering', 'Acara keluarga besar di rumah nenek', 1, '2026-01-12', '08:00:00', '15:00:00', 'medium', 'pending', 0, 30, 3, '2026-01-08 07:30:17', '2026-01-08 07:30:17');

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `activity_id` int(11) NOT NULL,
  `action` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `performed_by` int(11) DEFAULT NULL,
  `performed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `color` varchar(7) DEFAULT '#007bff',
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `color`, `description`, `created_at`) VALUES
(1, 'Pribadi', '#FF6B6B', 'Kegiatan pribadi dan keluarga', '2026-01-08 07:30:17'),
(2, 'Pekerjaan', '#4ECDC4', 'Tugas dan pekerjaan kantor', '2026-01-08 07:30:17'),
(3, 'Pendidikan', '#45B7D1', 'Kuliah, belajar, dan tugas', '2026-01-08 07:30:17'),
(4, 'Kesehatan', '#96CEB4', 'Kesehatan dan perawatan diri', '2026-01-08 07:30:17'),
(5, 'Hiburan', '#FFEAA7', 'Hiburan dan rekreasi', '2026-01-08 07:30:17'),
(6, 'Olahraga', '#DDA0DD', 'Olahraga dan fitness', '2026-01-08 07:30:17'),
(7, 'Meeting', '#98D8C8', 'Rapat dan pertemuan', '2026-01-08 07:30:17'),
(8, 'Deadline', '#F7DC6F', 'Batas waktu dan tenggat', '2026-01-08 07:30:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `full_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2a$10$ABCDEFGHIJKLMNOPQRSTUVWXYZ012345', 'admin@projectuas.com', 'Administrator', '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(2, 'user1', '$2a$10$ABCDEFGHIJKLMNOPQRSTUVWXYZ012345', 'user1@projectuas.com', 'John Doe', '2026-01-08 07:30:17', '2026-01-08 07:30:17'),
(3, 'user2', '$2a$10$ABCDEFGHIJKLMNOPQRSTUVWXYZ012345', 'user2@projectuas.com', 'Jane Smith', '2026-01-08 07:30:17', '2026-01-08 07:30:17');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_activities_date` (`activity_date`),
  ADD KEY `idx_activities_status` (`status`),
  ADD KEY `idx_activities_priority` (`priority`),
  ADD KEY `idx_activities_category` (`category_id`),
  ADD KEY `idx_activities_created_by` (`created_by`);

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_id` (`activity_id`),
  ADD KEY `performed_by` (`performed_by`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_username` (`username`),
  ADD KEY `idx_users_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activities`
--
ALTER TABLE `activities`
  ADD CONSTRAINT `activities_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `activities_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `activity_logs_ibfk_2` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
