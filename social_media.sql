-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 25, 2026 at 03:31 AM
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
-- Database: `social_media`
--

-- --------------------------------------------------------

--
-- Table structure for table `chat_notifications`
--

CREATE TABLE `chat_notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `from_user_id` int(11) NOT NULL,
  `message_preview` varchar(100) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_notifications`
--

INSERT INTO `chat_notifications` (`id`, `user_id`, `from_user_id`, `message_preview`, `is_read`, `created_at`) VALUES
(1, 3, 7, 'haloo', 0, '2026-05-23 13:50:09'),
(2, 3, 7, 'halo', 0, '2026-05-23 15:23:14'),
(3, 3, 7, 'bye', 0, '2026-05-23 15:23:33'),
(4, 3, 7, 'haii', 0, '2026-05-23 15:29:08'),
(5, 3, 7, 'hai', 0, '2026-05-23 15:30:41');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `user_id`, `post_id`, `comment`, `created_at`) VALUES
(2, 3, 5, 'wahh', '2026-05-24 08:43:05');

-- --------------------------------------------------------

--
-- Table structure for table `conversations`
--

CREATE TABLE `conversations` (
  `id` int(11) NOT NULL,
  `user1_id` int(11) NOT NULL,
  `user2_id` int(11) NOT NULL,
  `last_message` text DEFAULT NULL,
  `last_message_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conversations`
--

INSERT INTO `conversations` (`id`, `user1_id`, `user2_id`, `last_message`, `last_message_time`, `created_at`) VALUES
(1, 7, 3, 'malaz', '2026-05-24 13:27:32', '2026-05-23 13:50:09'),
(2, 3, 2, 'hlo', '2026-05-24 13:38:59', '2026-05-24 13:38:43'),
(3, 3, 5, 'hi, i miss u', '2026-05-24 13:39:17', '2026-05-24 13:39:17'),
(4, 3, 6, 'hiii', '2026-05-24 14:13:02', '2026-05-24 13:44:36'),
(5, 5, 7, 'hi', '2026-05-24 13:51:56', '2026-05-24 13:51:56'),
(6, 5, 2, 'hlo', '2026-05-24 13:52:15', '2026-05-24 13:52:15'),
(8, 3, 9, 'hlo', '2026-05-25 01:18:55', '2026-05-24 14:06:59'),
(9, 3, 10, 'halo', '2026-05-24 14:21:22', '2026-05-24 14:21:22'),
(10, 3, 11, 'mana', '2026-05-24 14:27:53', '2026-05-24 14:27:53');

-- --------------------------------------------------------

--
-- Table structure for table `friends`
--

CREATE TABLE `friends` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `friend_id` int(11) NOT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `friends`
--

INSERT INTO `friends` (`id`, `user_id`, `friend_id`, `status`, `created_at`, `updated_at`) VALUES
(3, 2, 3, 'accepted', '2026-05-22 02:29:17', '2026-05-23 03:22:38'),
(4, 4, 2, 'accepted', '2026-05-22 04:11:16', '2026-05-22 04:12:09'),
(5, 3, 4, 'pending', '2026-05-23 03:24:38', '2026-05-23 03:24:38'),
(6, 5, 3, 'accepted', '2026-05-23 06:06:10', '2026-05-23 06:07:47'),
(7, 5, 2, 'accepted', '2026-05-23 06:06:29', '2026-05-23 06:09:19'),
(8, 6, 2, 'pending', '2026-05-23 06:10:57', '2026-05-23 06:10:57'),
(10, 7, 5, 'accepted', '2026-05-23 10:42:24', '2026-05-24 13:51:32'),
(11, 3, 7, 'accepted', '2026-05-23 12:07:11', '2026-05-23 12:08:04'),
(12, 3, 6, 'accepted', '2026-05-24 13:40:00', '2026-05-24 13:43:20'),
(14, 9, 3, 'accepted', '2026-05-24 14:04:56', '2026-05-24 14:06:45'),
(15, 10, 3, 'accepted', '2026-05-24 14:19:07', '2026-05-24 14:20:49'),
(16, 11, 3, 'accepted', '2026-05-24 14:26:07', '2026-05-24 14:27:23');

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `likes`
--

INSERT INTO `likes` (`id`, `user_id`, `post_id`, `created_at`) VALUES
(4, 2, 4, '2026-05-22 01:54:41'),
(5, 5, 6, '2026-05-23 06:02:04'),
(8, 3, 5, '2026-05-24 08:42:49');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `conversation_id`, `sender_id`, `receiver_id`, `message`, `is_read`, `read_at`, `created_at`) VALUES
(1, 1, 7, 3, 'haloo', 1, '2026-05-24 12:49:18', '2026-05-23 13:50:09'),
(2, 1, 7, 3, 'halo', 1, '2026-05-24 12:49:18', '2026-05-23 15:23:14'),
(3, 1, 7, 3, 'bye', 1, '2026-05-24 12:49:18', '2026-05-23 15:23:33'),
(4, 1, 7, 3, 'haii', 1, '2026-05-24 12:49:18', '2026-05-23 15:29:07'),
(5, 1, 7, 3, 'hai', 1, '2026-05-24 12:49:18', '2026-05-23 15:30:41'),
(6, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:14'),
(7, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:17'),
(8, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:18'),
(9, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:19'),
(10, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:19'),
(11, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:20'),
(12, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:21'),
(13, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:22'),
(14, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:25'),
(15, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:25'),
(16, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:25'),
(17, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:25'),
(18, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:25'),
(19, 1, 7, 3, 'halooo', 1, '2026-05-24 12:49:18', '2026-05-23 15:32:26'),
(20, 1, 7, 3, '9haloo', 1, '2026-05-24 12:49:18', '2026-05-24 12:14:30'),
(21, 1, 3, 7, 'halooo', 1, '2026-05-24 13:14:07', '2026-05-24 12:49:25'),
(22, 1, 3, 7, 'haloo', 1, '2026-05-24 13:14:07', '2026-05-24 12:58:28'),
(23, 1, 3, 7, 'hooo', 1, '2026-05-24 13:14:07', '2026-05-24 12:58:39'),
(24, 1, 3, 7, 'hooo', 1, '2026-05-24 13:14:07', '2026-05-24 12:58:46'),
(25, 1, 3, 7, 'hi', 1, '2026-05-24 13:14:07', '2026-05-24 13:04:53'),
(26, 1, 3, 7, 'halooo', 1, '2026-05-24 13:14:07', '2026-05-24 13:05:13'),
(27, 1, 7, 3, 'Test message at 15:08:52', 1, '2026-05-24 13:33:37', '2026-05-24 13:08:52'),
(28, 1, 7, 3, 'haloo', 1, '2026-05-24 13:33:37', '2026-05-24 13:14:11'),
(29, 1, 7, 3, 'sudahh', 1, '2026-05-24 13:33:37', '2026-05-24 13:14:36'),
(30, 1, 7, 3, 'haluu', 1, '2026-05-24 13:33:37', '2026-05-24 13:14:50'),
(31, 1, 7, 3, 'malezzz', 1, '2026-05-24 13:33:37', '2026-05-24 13:16:10'),
(32, 1, 7, 3, 'ho', 1, '2026-05-24 13:33:37', '2026-05-24 13:17:22'),
(33, 1, 7, 3, 'wahh', 1, '2026-05-24 13:33:37', '2026-05-24 13:23:06'),
(34, 1, 7, 3, 'wuihhh', 1, '2026-05-24 13:33:37', '2026-05-24 13:23:10'),
(35, 1, 7, 3, 'aduh', 1, '2026-05-24 13:33:37', '2026-05-24 13:23:19'),
(36, 1, 7, 3, 'wuh', 1, '2026-05-24 13:33:37', '2026-05-24 13:26:42'),
(37, 1, 7, 3, 'malaz', 1, '2026-05-24 13:33:37', '2026-05-24 13:27:32'),
(38, 2, 3, 2, 'hii', 0, NULL, '2026-05-24 13:38:43'),
(39, 2, 3, 2, 'hlo', 0, NULL, '2026-05-24 13:38:59'),
(40, 3, 3, 5, 'hi, i miss u', 1, '2026-05-24 13:51:41', '2026-05-24 13:39:17'),
(41, 4, 3, 6, 'hlo', 0, NULL, '2026-05-24 13:44:36'),
(42, 5, 5, 7, 'hi', 0, NULL, '2026-05-24 13:51:56'),
(43, 6, 5, 2, 'hlo', 0, NULL, '2026-05-24 13:52:15'),
(45, 8, 3, 9, 'hii', 1, '2026-05-25 01:18:50', '2026-05-24 14:06:59'),
(46, 4, 3, 6, 'hiii', 0, NULL, '2026-05-24 14:13:02'),
(47, 8, 3, 9, 'fi', 1, '2026-05-25 01:18:50', '2026-05-24 14:16:33'),
(48, 9, 3, 10, 'halo', 0, NULL, '2026-05-24 14:21:22'),
(49, 10, 3, 11, 'mana', 0, NULL, '2026-05-24 14:27:53'),
(50, 8, 9, 3, 'hlo', 0, NULL, '2026-05-25 01:18:55');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL COMMENT 'Penerima notifikasi',
  `type` varchar(50) NOT NULL COMMENT 'like, comment, friend_request, friend_accepted, story_view',
  `sender_id` int(11) NOT NULL COMMENT 'Pengirim notifikasi',
  `target_id` int(11) DEFAULT NULL COMMENT 'ID post/comment/story',
  `content` text DEFAULT NULL,
  `is_read` tinyint(4) DEFAULT 0 COMMENT '0=belum dibaca, 1=sudah dibaca',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `type`, `sender_id`, `target_id`, `content`, `is_read`, `created_at`) VALUES
(1, 7, 'friend_request', 3, NULL, NULL, 1, '2026-05-23 12:07:11'),
(2, 3, 'friend_accepted', 7, NULL, NULL, 1, '2026-05-23 12:08:04'),
(3, 3, 'like', 7, 2, NULL, 1, '2026-05-23 12:55:20'),
(4, 7, 'story_view', 3, 2, NULL, 1, '2026-05-24 08:41:03'),
(5, 7, 'story_view', 3, 3, NULL, 1, '2026-05-24 08:41:09'),
(6, 2, 'like', 3, 5, NULL, 0, '2026-05-24 08:42:49'),
(7, 2, 'comment', 3, 5, NULL, 0, '2026-05-24 08:43:05'),
(8, 6, 'friend_request', 3, NULL, NULL, 1, '2026-05-24 13:40:00'),
(9, 3, 'friend_accepted', 6, NULL, NULL, 1, '2026-05-24 13:43:20'),
(10, 7, 'friend_accepted', 5, NULL, NULL, 0, '2026-05-24 13:51:32'),
(13, 3, 'friend_request', 9, NULL, NULL, 1, '2026-05-24 14:04:56'),
(14, 9, 'friend_accepted', 3, NULL, NULL, 1, '2026-05-24 14:06:45'),
(15, 3, 'friend_request', 10, NULL, NULL, 1, '2026-05-24 14:19:07'),
(16, 10, 'friend_accepted', 3, NULL, NULL, 0, '2026-05-24 14:20:49'),
(17, 3, 'friend_request', 11, NULL, NULL, 0, '2026-05-24 14:26:07'),
(18, 11, 'friend_accepted', 3, NULL, NULL, 0, '2026-05-24 14:27:23');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `user_id`, `content`, `image`, `created_at`) VALUES
(4, 2, 'lelah', NULL, '2026-05-21 14:03:14'),
(5, 2, 'haloo\r\n', NULL, '2026-05-21 23:26:14'),
(6, 4, 'keonhyeon pcrn\r\n', NULL, '2026-05-22 04:10:45');

-- --------------------------------------------------------

--
-- Table structure for table `stories`
--

CREATE TABLE `stories` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `media` varchar(255) NOT NULL,
  `media_type` enum('image','video') DEFAULT 'image',
  `caption` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NOT NULL DEFAULT (current_timestamp() + interval 24 hour),
  `views` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stories`
--

INSERT INTO `stories` (`id`, `user_id`, `media`, `media_type`, `caption`, `created_at`, `expires_at`, `views`) VALUES
(1, 7, '1779517522_7_Screenshot (2).png', 'image', 'waduh', '2026-05-23 06:25:22', '2026-05-24 06:25:22', 0),
(2, 7, '1779534481_7.png', 'image', 'waduchh', '2026-05-23 11:08:01', '2026-05-24 11:08:01', 0),
(3, 7, '1779534495_7.png', 'image', '..', '2026-05-23 11:08:15', '2026-05-24 11:08:15', 0),
(4, 9, '1779671910_9.png', 'image', 'hihih', '2026-05-25 01:18:30', '2026-05-26 01:18:30', 0);

-- --------------------------------------------------------

--
-- Table structure for table `story_views`
--

CREATE TABLE `story_views` (
  `id` int(11) NOT NULL,
  `story_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `story_views`
--

INSERT INTO `story_views` (`id`, `story_id`, `user_id`, `viewed_at`) VALUES
(1, 1, 3, '2026-05-23 06:43:54'),
(2, 1, 7, '2026-05-23 10:36:01'),
(13, 2, 7, '2026-05-23 11:08:30'),
(14, 3, 7, '2026-05-23 11:08:35'),
(26, 2, 3, '2026-05-24 08:41:03'),
(27, 3, 3, '2026-05-24 08:41:08');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `bio` text DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `profile_pic` varchar(255) DEFAULT 'default.png',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `cover_photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `full_name`, `email`, `bio`, `location`, `website`, `password`, `profile_pic`, `created_at`, `cover_photo`) VALUES
(2, 'jaemin', 'jaemin', 'jaemin13@gmail.com', 'hai', 'poli', 'https://open.spotify.com/album/3BmcYMh0KYsimWL6p2gPa9?highlight=spotify:track:0aPZbnkMoWJaJ5CNVLCj8S#login', '$2y$10$qtR/Lmgl9exvnatvE2dvkOWmE7IrBxXGA/pSFQGlzdz62pF/RIVGC', 'default.png', '2026-05-21 06:12:00', NULL),
(3, 'tirza kezia', 'kezia tirza', 'kezia@gmail.com', 'be your self', 'poli', 'https://open.spotify.com/album/3BmcYMh0KYsimWL6p2gPa9?highlight=spotify:track:0aPZbnkMoWJaJ5CNVLCj8S#login', '$2y$10$8CN/aTwyLsiDsp24kLUgK.Zwf/Lt/uxdQ0lke2N9GJTW7sjBFLvbi', '1779510246_images.jpg', '2026-05-21 06:17:42', '1779510238_cover_images.jpg'),
(4, 'keonhyeon', 'liona', 'brenettyalionalasano@gmail.com', NULL, NULL, NULL, '$2y$10$e8cEu3SuedMFJz47otzbwOxJ4L0/zKn5ih4UpIAfs/ceHFYweHkvS', 'default.png', '2026-05-22 04:10:21', NULL),
(5, 'queen', 'amerlia queenshe', 'queen@gmail.com', NULL, NULL, NULL, '$2y$10$6GVjj/PTNG3kT.bie/wtE.0j9p/i8GmVD045vFfM7FLZ9Kun2iPhG', 'default.png', '2026-05-23 05:49:38', NULL),
(6, 'jeno', 'jeno', 'jeno@gmail.com', NULL, NULL, NULL, '$2y$10$1cG0eg22JGEhn8mPDF2JDekrwHKPJmHHkMsojzYbpGzL8WewE1/Cy', 'default.png', '2026-05-23 06:10:36', NULL),
(7, 'kenzhi', 'kenzhi', 'kenzhi@gmail.com', NULL, NULL, NULL, '$2y$10$0ggbysbMziI1h3A.DPUlI.ltIetvwl8/Qesf60HeYaBPyomxT2tB2', '1779516995_Screenshot (2).png', '2026-05-23 06:16:35', NULL),
(9, 'sya', 'sya', 'sya@gmail.com', NULL, NULL, NULL, '$2y$10$jKinfknsUiy9YxcYKUvHFuk7lxGMHMPq6OnFeT95FL165ciksBdlK', NULL, '2026-05-24 14:04:43', NULL),
(10, 'lia', 'lia', 'lia@gmail.com', NULL, NULL, NULL, '$2y$10$mByTrp0nbfMZzIEUJkvzYO5ePuaz93TmnpGGqHQwS3/thjiJeaGd.', NULL, '2026-05-24 14:18:52', NULL),
(11, 'heli', 'heli', 'heli@gmail.com', NULL, NULL, NULL, '$2y$10$hxn4vNUoq0ntheR7g0kqIOtp994/2e5x2e0yZ.mDMBrYf5wu4W71m', NULL, '2026-05-24 14:25:52', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chat_notifications`
--
ALTER TABLE `chat_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `from_user_id` (`from_user_id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `post_id` (`post_id`);

--
-- Indexes for table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_conversation` (`user1_id`,`user2_id`),
  ADD KEY `user2_id` (`user2_id`);

--
-- Indexes for table `friends`
--
ALTER TABLE `friends`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_friendship` (`user_id`,`friend_id`),
  ADD KEY `friend_id` (`friend_id`);

--
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_like` (`user_id`,`post_id`),
  ADD KEY `post_id` (`post_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `idx_user_unread` (`user_id`,`is_read`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `stories`
--
ALTER TABLE `stories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `story_views`
--
ALTER TABLE `story_views`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_view` (`story_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chat_notifications`
--
ALTER TABLE `chat_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `friends`
--
ALTER TABLE `friends`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `stories`
--
ALTER TABLE `stories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `story_views`
--
ALTER TABLE `story_views`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `chat_notifications`
--
ALTER TABLE `chat_notifications`
  ADD CONSTRAINT `chat_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chat_notifications_ibfk_2` FOREIGN KEY (`from_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `conversations`
--
ALTER TABLE `conversations`
  ADD CONSTRAINT `conversations_ibfk_1` FOREIGN KEY (`user1_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `conversations_ibfk_2` FOREIGN KEY (`user2_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `friends`
--
ALTER TABLE `friends`
  ADD CONSTRAINT `friends_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `friends_ibfk_2` FOREIGN KEY (`friend_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `likes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `likes_ibfk_2` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_ibfk_3` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stories`
--
ALTER TABLE `stories`
  ADD CONSTRAINT `stories_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `story_views`
--
ALTER TABLE `story_views`
  ADD CONSTRAINT `story_views_ibfk_1` FOREIGN KEY (`story_id`) REFERENCES `stories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `story_views_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
