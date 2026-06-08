-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th1 04, 2026 lúc 03:40 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `chatapp`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `calls`
--

CREATE TABLE `calls` (
  `id` bigint(20) NOT NULL,
  `caller` varchar(50) DEFAULT NULL,
  `callee` varchar(100) DEFAULT NULL,
  `call_type` enum('AUDIO','VIDEO') DEFAULT 'VIDEO',
  `start_time` datetime DEFAULT current_timestamp(),
  `end_time` datetime DEFAULT NULL,
  `duration` int(11) DEFAULT 0,
  `status` enum('ONGOING','COMPLETED','MISSED','REJECTED','BUSY') DEFAULT 'ONGOING',
  `recording_path` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `calls`
--

INSERT INTO `calls` (`id`, `caller`, `callee`, `call_type`, `start_time`, `end_time`, `duration`, `status`, `recording_path`) VALUES
(39, '1212', '1234', 'VIDEO', '2026-01-02 15:39:46', '2026-01-02 15:40:04', 17, 'COMPLETED', NULL),
(40, '1234', '1212', 'VIDEO', '2026-01-03 16:24:13', '2026-01-03 16:24:25', 11, 'COMPLETED', NULL),
(41, '1212', '1234', 'VIDEO', '2026-01-03 16:26:59', '2026-01-03 16:27:18', 19, 'COMPLETED', NULL),
(42, '1212', '1234', 'VIDEO', '2026-01-03 16:35:01', '2026-01-03 16:35:33', 31, 'COMPLETED', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `files`
--

CREATE TABLE `files` (
  `id` bigint(20) NOT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `sender` varchar(50) DEFAULT NULL,
  `receiver` varchar(100) DEFAULT NULL,
  `size` bigint(20) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `path` varchar(500) DEFAULT NULL,
  `thumbnail` varchar(500) DEFAULT NULL,
  `sent_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `groups`
--

CREATE TABLE `groups` (
  `name` varchar(50) NOT NULL,
  `creator` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `groups`
--

INSERT INTO `groups` (`name`, `creator`, `created_at`) VALUES
('A', '1212', '2026-01-02 15:38:47');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `group_members`
--

CREATE TABLE `group_members` (
  `group_name` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `joined_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `group_members`
--

INSERT INTO `group_members` (`group_name`, `username`, `joined_at`) VALUES
('A', '1234', '2026-01-02 15:39:35');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) NOT NULL,
  `type` enum('BROADCAST','PRIVATE','GROUP','VOICE','CALL','SYSTEM','EMOJI') NOT NULL,
  `sender` varchar(50) DEFAULT NULL,
  `receiver` varchar(100) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `file_id` bigint(20) DEFAULT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `username` varchar(50) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `online` tinyint(1) DEFAULT 0,
  `last_seen` datetime DEFAULT NULL,
  `avatar` varchar(500) DEFAULT 'default.png',
  `email` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`username`, `password`, `online`, `last_seen`, `avatar`, `email`, `reset_token`, `reset_expiry`) VALUES
('1212', '$2a$12$fHw/y5owpZpCzTTV1mF2aO8GQxBny.S2OvJjANsnsn/FsDQmciUmW', 1, '2026-01-04 21:32:42', 'default.png', NULL, NULL, NULL),
('1234', '$2a$12$I55GWourHJUKg5D.BGgUDuEJafxE/hfWccVhDNfQFn/y3ZxvVdwT2', 1, '2026-01-04 21:32:53', 'default.png', NULL, NULL, NULL),
('SERVER', 'SYSTEM_ACCOUNT_DO_NOT_LOGIN', 1, '2026-01-03 15:25:12', 'default.png', NULL, NULL, NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `calls`
--
ALTER TABLE `calls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_caller` (`caller`),
  ADD KEY `idx_callee` (`callee`);

--
-- Chỉ mục cho bảng `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_receiver` (`receiver`);

--
-- Chỉ mục cho bảng `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`name`),
  ADD KEY `creator` (`creator`);

--
-- Chỉ mục cho bảng `group_members`
--
ALTER TABLE `group_members`
  ADD PRIMARY KEY (`group_name`,`username`),
  ADD KEY `group_members_ibfk_2` (`username`);

--
-- Chỉ mục cho bảng `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender` (`sender`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_reset_token` (`reset_token`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `calls`
--
ALTER TABLE `calls`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT cho bảng `files`
--
ALTER TABLE `files`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT cho bảng `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=266;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `calls`
--
ALTER TABLE `calls`
  ADD CONSTRAINT `fk_calls_callee` FOREIGN KEY (`callee`) REFERENCES `users` (`username`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_calls_caller` FOREIGN KEY (`caller`) REFERENCES `users` (`username`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `groups`
--
ALTER TABLE `groups`
  ADD CONSTRAINT `groups_ibfk_1` FOREIGN KEY (`creator`) REFERENCES `users` (`username`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `group_members`
--
ALTER TABLE `group_members`
  ADD CONSTRAINT `group_members_ibfk_1` FOREIGN KEY (`group_name`) REFERENCES `groups` (`name`) ON DELETE CASCADE,
  ADD CONSTRAINT `group_members_ibfk_2` FOREIGN KEY (`username`) REFERENCES `users` (`username`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender`) REFERENCES `users` (`username`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
