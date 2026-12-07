-- SINAGA MySQL/MariaDB database export
-- Generated from the active database/database.sqlite.
-- Create an empty database with utf8mb4, then import this file.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `account_session_locks` (
  `user_id` BIGINT UNSIGNED NOT NULL,
  `session_id` VARCHAR(191) NOT NULL,
  `last_seen_at` DATETIME NOT NULL,
  `created_at` DATETIME,
  `updated_at` DATETIME,
  KEY `account_session_locks_last_seen_at_index` (`last_seen_at`),
  UNIQUE KEY `account_session_locks_session_id_unique` (`session_id`),
  CONSTRAINT `fk_account_session_locks_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `activity_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED,
  `article_id` BIGINT UNSIGNED,
  `action` VARCHAR(255) NOT NULL,
  `detail` VARCHAR(255) NOT NULL DEFAULT '',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  KEY `activity_logs_created_at_index` (`created_at`),
  CONSTRAINT `fk_activity_logs_article_id` FOREIGN KEY (`article_id`) REFERENCES `articles` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_activity_logs_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `articles` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `author_id` BIGINT UNSIGNED,
  `category_id` BIGINT UNSIGNED,
  `title` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(191) NOT NULL,
  `excerpt` VARCHAR(255) NOT NULL DEFAULT '',
  `body` LONGTEXT NOT NULL,
  `cover_image` VARCHAR(255),
  `status` VARCHAR(191) NOT NULL DEFAULT 'draft',
  `revision_note` TEXT,
  `published_at` DATETIME,
  `created_at` DATETIME,
  `updated_at` DATETIME,
  `author_name` VARCHAR(255),
  `updated_by` BIGINT UNSIGNED,
  `updated_by_name` VARCHAR(255),
  KEY `articles_status_index` (`status`),
  UNIQUE KEY `articles_slug_unique` (`slug`),
  KEY `articles_published_at_index` (`published_at`),
  CONSTRAINT `fk_articles_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_articles_author_id` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_articles_category_id` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `cache` (
  `key` VARCHAR(191) NOT NULL,
  `value` TEXT NOT NULL,
  `expiration` INT NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `cache_locks` (
  `key` VARCHAR(191) NOT NULL,
  `owner` VARCHAR(255) NOT NULL,
  `expiration` INT NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `categories` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(191) NOT NULL,
  `slug` VARCHAR(191) NOT NULL,
  `created_at` DATETIME,
  `updated_at` DATETIME,
  UNIQUE KEY `categories_slug_unique` (`slug`),
  UNIQUE KEY `categories_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `contact_messages` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `subject` VARCHAR(255) NOT NULL,
  `message` TEXT NOT NULL,
  `read_at` DATETIME,
  `created_at` DATETIME,
  `updated_at` DATETIME
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `content_entries` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `author_id` BIGINT UNSIGNED,
  `type` VARCHAR(191) NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255),
  `excerpt` VARCHAR(255) NOT NULL DEFAULT '',
  `body` LONGTEXT,
  `image_path` VARCHAR(255),
  `document_path` VARCHAR(255),
  `location` VARCHAR(255),
  `starts_at` DATETIME,
  `metadata` TEXT,
  `published` TINYINT(1) NOT NULL DEFAULT '0',
  `sort_order` INT NOT NULL DEFAULT '0',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  `author_name` VARCHAR(255),
  KEY `content_entries_published_index` (`published`),
  KEY `content_entries_starts_at_index` (`starts_at`),
  KEY `content_entries_type_index` (`type`),
  KEY `content_entries_type_published_sort_order_index` (`type`, `published`, `sort_order`),
  CONSTRAINT `fk_content_entries_author_id` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `failed_jobs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` VARCHAR(191) NOT NULL,
  `connection` VARCHAR(191) NOT NULL,
  `queue` VARCHAR(191) NOT NULL,
  `payload` LONGTEXT NOT NULL,
  `exception` LONGTEXT NOT NULL,
  `failed_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`, `queue`, `failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `job_batches` (
  `id` VARCHAR(191) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `total_jobs` INT NOT NULL,
  `pending_jobs` INT NOT NULL,
  `failed_jobs` INT NOT NULL,
  `failed_job_ids` TEXT NOT NULL,
  `options` TEXT,
  `cancelled_at` INT,
  `created_at` INT NOT NULL,
  `finished_at` INT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `jobs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` VARCHAR(191) NOT NULL,
  `payload` LONGTEXT NOT NULL,
  `attempts` INT NOT NULL,
  `reserved_at` INT,
  `available_at` INT NOT NULL,
  `created_at` INT NOT NULL,
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `media_assets` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `uploaded_by` BIGINT UNSIGNED,
  `path` VARCHAR(191) NOT NULL,
  `mime_type` VARCHAR(255) NOT NULL,
  `size` INT NOT NULL,
  `alt_text` VARCHAR(255) NOT NULL DEFAULT '',
  `caption` VARCHAR(255) NOT NULL DEFAULT '',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  UNIQUE KEY `media_assets_path_unique` (`path`),
  CONSTRAINT `fk_media_assets_uploaded_by` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `migrations` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` VARCHAR(255) NOT NULL,
  `batch` INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `password_reset_tokens` (
  `email` VARCHAR(191) NOT NULL,
  `token` VARCHAR(255) NOT NULL,
  `created_at` DATETIME,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `sessions` (
  `id` VARCHAR(191) NOT NULL,
  `user_id` BIGINT UNSIGNED,
  `ip_address` VARCHAR(255),
  `user_agent` TEXT,
  `payload` LONGTEXT NOT NULL,
  `last_activity` INT NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_last_activity_index` (`last_activity`),
  KEY `sessions_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `site_settings` (
  `key` VARCHAR(191) NOT NULL,
  `value` TEXT,
  `created_at` DATETIME,
  `updated_at` DATETIME,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `spmb_announcements` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `body` LONGTEXT NOT NULL,
  `starts_at` DATETIME,
  `published` TINYINT(1) NOT NULL DEFAULT '0',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  KEY `spmb_announcements_published_index` (`published`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `spmb_contacts` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `role` VARCHAR(255),
  `phone` VARCHAR(255) NOT NULL,
  `office_hours` VARCHAR(255),
  `note` TEXT,
  `published` TINYINT(1) NOT NULL DEFAULT '0',
  `sort_order` INT NOT NULL DEFAULT '0',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  KEY `spmb_contacts_published_index` (`published`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `spmb_photos` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `caption` TEXT,
  `image_path` VARCHAR(255) NOT NULL,
  `published` TINYINT(1) NOT NULL DEFAULT '0',
  `sort_order` INT NOT NULL DEFAULT '0',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  KEY `spmb_photos_published_index` (`published`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `spmb_settings` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL DEFAULT 'Penerimaan Murid Baru',
  `school_year` VARCHAR(255),
  `introduction` TEXT,
  `schedule` TEXT,
  `requirements` TEXT,
  `steps` TEXT,
  `documents` TEXT,
  `quota` INT,
  `fee_information` TEXT,
  `registration_url` VARCHAR(255),
  `poster_path` VARCHAR(255),
  `published` TINYINT(1) NOT NULL DEFAULT '0',
  `created_at` DATETIME,
  `updated_at` DATETIME,
  `status` VARCHAR(255) NOT NULL DEFAULT 'preparation',
  `important_links` TEXT,
  `poster_caption` VARCHAR(255),
  KEY `spmb_settings_published_index` (`published`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE `users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(191) NOT NULL,
  `email_verified_at` DATETIME,
  `password` VARCHAR(255) NOT NULL,
  `remember_token` VARCHAR(255),
  `created_at` DATETIME,
  `updated_at` DATETIME,
  `role` VARCHAR(191) NOT NULL DEFAULT 'teacher',
  `active` TINYINT(1) NOT NULL DEFAULT '1',
  `username` VARCHAR(191),
  UNIQUE KEY `users_username_unique` (`username`),
  KEY `users_active_index` (`active`),
  KEY `users_role_index` (`role`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `account_session_locks` (`user_id`, `session_id`, `last_seen_at`, `created_at`, `updated_at`) VALUES
(19, '0ec40247-6ca0-4ca9-98e2-996d37abb89c', '2026-11-08 13:53:03', '2026-11-08 12:22:52', '2026-11-08 13:53:03');

INSERT INTO `activity_logs` (`id`, `user_id`, `article_id`, `action`, `detail`, `created_at`, `updated_at`) VALUES
(89, 19, NULL, 'login', 'Masuk ke panel', '2026-11-07 21:24:24', '2026-11-07 21:24:24'),
(90, 19, NULL, 'perbarui foto Foto kepala sekolah', 'WhatsApp Image 2026-11-05 at 21.16.07(1).jpeg', '2026-11-07 21:28:57', '2026-11-07 21:28:57'),
(91, 19, NULL, 'hapus extracurricular', 'bantengan', '2026-11-07 21:29:48', '2026-11-07 21:29:48'),
(92, 19, NULL, 'hapus extracurricular', 'pik r', '2026-11-07 21:29:51', '2026-11-07 21:29:51'),
(93, 19, NULL, 'hapus extracurricular', 'jaranan', '2026-11-07 21:29:53', '2026-11-07 21:29:53'),
(94, 19, NULL, 'hapus extracurricular', 'osis', '2026-11-07 21:29:56', '2026-11-07 21:29:56'),
(95, 19, NULL, 'buat extracurricular', 'OSIS (Organisasi Siswa Intra Sekolah)', '2026-11-07 21:32:55', '2026-11-07 21:32:55'),
(96, 19, NULL, 'buat extracurricular', 'PMR (Palang Merah Remaja)', '2026-11-07 21:33:46', '2026-11-07 21:33:46'),
(97, 19, NULL, 'buat extracurricular', 'PRAMUKA', '2026-11-07 21:34:43', '2026-11-07 21:34:43'),
(98, 19, NULL, 'buat extracurricular', 'KARAWITAN', '2026-11-07 21:35:30', '2026-11-07 21:35:30'),
(99, 19, NULL, 'buat extracurricular', 'TARI', '2026-11-07 21:36:30', '2026-11-07 21:36:30'),
(100, 19, NULL, 'buat extracurricular', 'SILAT', '2026-11-07 21:37:46', '2026-11-07 21:37:46'),
(101, 19, NULL, 'buat extracurricular', 'KARATE', '2026-11-07 21:38:06', '2026-11-07 21:38:06'),
(102, 19, NULL, 'buat extracurricular', 'BASKET', '2026-11-07 21:38:24', '2026-11-07 21:38:24'),
(103, 19, NULL, 'buat extracurricular', 'VOLI', '2026-11-07 21:38:45', '2026-11-07 21:38:45'),
(104, 19, NULL, 'buat extracurricular', 'SEPAK BOLA / FUTSAL', '2026-11-07 21:39:13', '2026-11-07 21:39:13'),
(105, 19, NULL, 'buat extracurricular', 'BOLA TANGAN', '2026-11-07 21:39:30', '2026-11-07 21:39:30'),
(106, 19, NULL, 'buat extracurricular', 'PASKIBRAKA', '2026-11-07 21:40:15', '2026-11-07 21:40:15'),
(107, 19, NULL, 'buat extracurricular', 'BTQ (Baca Tulis Al-Qur''an)', '2026-11-07 21:45:10', '2026-11-07 21:45:10'),
(108, 19, NULL, 'buat extracurricular', 'PADUAN SUARA (PADUS)', '2026-11-07 21:45:45', '2026-11-07 21:45:45'),
(109, 19, NULL, 'buat extracurricular', 'OSN (Olimpiade Sains Nasional)', '2026-11-07 21:46:30', '2026-11-07 21:46:30'),
(110, 19, NULL, 'buat extracurricular', 'QADRAH', '2026-11-07 21:47:16', '2026-11-07 21:47:16'),
(111, 19, NULL, 'buat extracurricular', 'PKS (Patroli Keamanan Sekolah)', '2026-11-07 21:47:46', '2026-11-07 21:47:46'),
(112, 19, NULL, 'buat gallery', 'bersih', '2026-11-07 21:49:55', '2026-11-07 21:49:55'),
(113, 19, NULL, 'hapus gallery', 'kegiatan mbg', '2026-11-07 22:05:38', '2026-11-07 22:05:38'),
(114, 19, NULL, 'hapus gallery', 'kegiatan tarung', '2026-11-07 22:05:44', '2026-11-07 22:05:44'),
(115, 19, NULL, 'hapus gallery', 'andap asoy', '2026-11-07 22:05:48', '2026-11-07 22:05:48'),
(116, 19, NULL, 'hapus gallery', 'icikiwir berlari', '2026-11-07 22:05:53', '2026-11-07 22:05:53'),
(117, 19, NULL, 'hapus gallery', 'smaboy green army', '2026-11-07 22:05:56', '2026-11-07 22:05:56'),
(118, 19, NULL, 'hapus gallery', 'bersih', '2026-11-07 22:06:01', '2026-11-07 22:06:01'),
(119, 19, NULL, 'buat gallery', 'Upacara 17 Agustus', '2026-11-07 22:07:07', '2026-11-07 22:07:07'),
(120, 19, NULL, 'buat gallery', 'Gelar Karya P5 "Sampahku Inspirasi"', '2026-11-07 22:07:58', '2026-11-07 22:07:58'),
(121, 19, NULL, 'buat gallery', 'Jumat Sehat', '2026-11-07 22:08:51', '2026-11-07 22:08:51'),
(122, 19, NULL, 'buat gallery', 'Gelar Karya P5 "Tari"', '2026-11-07 22:09:29', '2026-11-07 22:09:29'),
(123, 19, NULL, 'buat gallery', 'Pemilihan Ketua Osis', '2026-11-07 22:10:18', '2026-11-07 22:10:18'),
(124, 19, NULL, 'logout', 'Keluar dari panel', '2026-11-07 22:14:52', '2026-11-07 22:14:52'),
(125, 14, NULL, 'login', 'Masuk ke panel', '2026-11-07 22:14:57', '2026-11-07 22:14:57'),
(126, 19, NULL, 'login', 'Masuk ke panel', '2026-11-07 22:28:01', '2026-11-07 22:28:01'),
(127, 15, NULL, 'login', 'Masuk ke panel', '2026-11-07 22:28:49', '2026-11-07 22:28:49'),
(128, 15, NULL, 'logout', 'Keluar dari panel', '2026-11-07 22:28:49', '2026-11-07 22:28:49'),
(129, 14, NULL, 'logout', 'Keluar dari panel', '2026-11-07 22:49:53', '2026-11-07 22:49:53'),
(130, 20, NULL, 'login', 'Masuk ke panel', '2026-11-07 23:35:51', '2026-11-07 23:35:51'),
(131, 20, NULL, 'logout', 'Keluar dari panel', '2026-11-07 23:36:18', '2026-11-07 23:36:18'),
(132, 14, NULL, 'login', 'Masuk ke panel', '2026-11-07 23:36:24', '2026-11-07 23:36:24'),
(133, 14, NULL, 'logout', 'Keluar dari panel', '2026-11-07 23:38:43', '2026-11-07 23:38:43'),
(134, 19, NULL, 'login', 'Masuk ke panel', '2026-11-07 23:49:55', '2026-11-07 23:49:55'),
(135, 19, NULL, 'logout', 'Keluar dari panel', '2026-11-07 23:52:03', '2026-11-07 23:52:03'),
(136, 14, NULL, 'login', 'Masuk ke panel', '2026-11-07 23:52:08', '2026-11-07 23:52:08'),
(137, 14, NULL, 'login', 'Masuk ke panel', '2026-11-08 12:14:43', '2026-11-08 12:14:43'),
(138, 14, 1, 'kirim artikel', 'tes', '2026-11-08 12:16:11', '2026-11-08 12:16:11'),
(139, 14, 2, 'kirim artikel', 'tesssttt', '2026-11-08 12:20:21', '2026-11-08 12:20:21'),
(140, 14, NULL, 'logout', 'Keluar dari panel', '2026-11-08 12:22:38', '2026-11-08 12:22:38'),
(141, 19, NULL, 'login', 'Masuk ke panel', '2026-11-08 12:22:52', '2026-11-08 12:22:52'),
(142, 19, NULL, 'perbarui pengaturan footer', 'Identitas, navigasi, kontak, dan media sosial', '2026-11-08 13:12:45', '2026-11-08 13:12:45'),
(143, 19, NULL, 'perbarui pengaturan footer', 'Identitas, navigasi, kontak, dan media sosial', '2026-11-08 13:13:46', '2026-11-08 13:13:46'),
(144, 19, NULL, 'perbarui pengaturan footer', 'Identitas, navigasi, kontak, dan media sosial', '2026-11-08 13:14:26', '2026-11-08 13:14:26'),
(145, 19, NULL, 'perbarui pengaturan footer', 'Identitas, navigasi, kontak, dan media sosial', '2026-11-08 13:43:28', '2026-11-08 13:43:28');

INSERT INTO `articles` (`id`, `author_id`, `category_id`, `title`, `slug`, `excerpt`, `body`, `cover_image`, `status`, `revision_note`, `published_at`, `created_at`, `updated_at`, `author_name`, `updated_by`, `updated_by_name`) VALUES
(1, 14, 1, 'tes', 'tes', '', '1234567890qwertyuasdfghjklzxcvbnm,dfghjrtyui', 'media/M5SgFxEbj239NgmCdodUcrVTNQEoawvBwJA3CMe7.png', 'published', NULL, '2026-11-08 12:15:00', '2026-11-08 12:16:11', '2026-11-08 12:16:11', 'Guru 1', NULL, NULL),
(2, 14, NULL, 'tesssttt', 'tesssttt', '1234567890jljkhiuyhukjmnmjgyhtfbvszacewAEWSAGFUTRFHJLKYHKL.I.''P0OOLIJKJHYJTGGHYTEDFSXFVRED5RTWSGH', '<b><i><u>UTORPOKEFK[WR][WLDCXZ.F;XCVGLMCVB,. MCV,GJUIRGT,HLAIPYEOIFHEWISOHIKHDKIHADIUEYHDQAIWJHDSA,ZHNDMCGFUSDGBNZBXGMZ&lt;xdKHNZ,.nZ,MCHNQAEUDHNMZ,XsDXHN,ZMxBZnC BHJCV DNVCNDCVSHEYFCFEFGYc,KHCGBN SEYHBZXNFWgsbn FGYBSN YbncdgacdgsaUYKNMHYSAUDB ACGHWGghuhsdvaghvadgshnb nhzsdjschbedkuakshdnkjahnnakncdjkdhfuehnscnn ksdmclkdowqidowyhdwugdnasmmckIUWDTGKNZMk</u></i></b>', 'media/FeksbGShTMxP8hbVELfz7BFXVd8d9RL246XEgeUH.png', 'published', NULL, '2026-11-08 12:22:00', '2026-11-08 12:20:21', '2026-11-08 12:20:21', 'Guru 1', NULL, NULL);

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('sinaga-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1794115432;', 1794115432),
('sinaga-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1794115432);

INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Berita', 'berita', '2026-11-03 08:27:22', '2026-11-03 08:27:22'),
(2, 'Kegiatan', 'kegiatan', '2026-11-03 08:27:22', '2026-11-03 08:27:22'),
(3, 'Prestasi', 'prestasi', '2026-11-03 08:27:22', '2026-11-03 08:27:22');

INSERT INTO `content_entries` (`id`, `author_id`, `type`, `title`, `slug`, `excerpt`, `body`, `image_path`, `document_path`, `location`, `starts_at`, `metadata`, `published`, `sort_order`, `created_at`, `updated_at`, `author_name`) VALUES
(5, 1, 'learning_activity', 'Kegiatan Pembelajaran', 'kegiatan-pembelajaran-f3rle', 'iloveu sinaga', 'sinaga bisa sinaga hebat sinaga jos sinaga keren', 'media/StuDQYdcsy6uU12PeNzkfRx4OiYghKQzo3Khlxj1.jpg', NULL, NULL, NULL, '[]', 1, 0, '2026-11-02 05:51:38', '2026-11-02 13:31:03', NULL),
(6, 1, 'education_calendar', 'Kalender Pendidikan', 'kalender-pendidikan-9uyoz', '', 'sinaga', 'media/dezkHz0j8UB6oPJe8vpOIJitCMIvETyw4nKx93mz.jpg', NULL, NULL, NULL, '[]', 1, 0, '2026-11-02 05:51:50', '2026-11-02 05:51:50', NULL),
(7, 1, 'academic_program', 'Program Ekstrakurikuler', 'program-ekstrakurikuler-dzesh', '', 'sinaga', 'media/wM98RIGGnkvsAwiWlc8VDC0mYLnpJXZ1f9q2NWNm.jpg', NULL, NULL, NULL, '{"program_category":"kokurikuler"}', 1, 0, '2026-11-02 05:52:01', '2026-11-02 05:52:01', NULL),
(8, 1, 'academic_assessment', 'Informasi Asesmen Akademik', 'informasi-asesmen-akademik-1wm8g', '', 'sinaga', 'media/9MGMLu1q4iOm37ONNCN4W5GTP0NDeg0LOzcAyqw7.jpg', NULL, NULL, NULL, '[]', 1, 0, '2026-11-02 05:52:14', '2026-11-02 05:52:14', NULL),
(9, 1, 'announcement', 'Kegiatan Classmeeting', 'kegiatan-classmeeting-ufykb', 'Classmeting siswa/i SMPN 1 Gondang 2026', 'Classmeting siswa/i SMPN 1 Gondang 2026', 'media/QBmjHu2CYtyYDdym1aYMInWz4zQclDhqSdtIsX81.jpg', NULL, 'Lapangan Utama', '2026-11-12 00:00:00', '[]', 1, 1, '2026-11-02 05:55:29', '2026-11-02 05:56:08', NULL),
(21, 1, 'announcement', 'Ramadhan Fest', 'ramadhan-fest-eza7s', 'Kegiatan ramadhan', '---', 'media/CbWfSVSYKa857ffVY9ZtdTgALFbn9Jq4ljL48KuO.jpg', NULL, 'Mushola', '2026-11-26 00:00:00', '[]', 1, 2, '2026-11-02 10:26:50', '2026-11-02 10:27:33', NULL),
(23, 19, 'extracurricular', 'OSIS (Organisasi Siswa Intra Sekolah)', 'osis-organisasi-siswa-intra-sekolah-ay5mw', 'Wadah organisasi siswa untuk mengembangkan jiwa kepemimpinan, kedisiplinan, tanggung jawab, dan kreativitas dalam lingkungan sekolah.', 'OSIS merupakan organisasi resmi siswa yang menjadi sarana bagi peserta didik untuk belajar berorganisasi, bekerja sama, dan mengembangkan kemampuan kepemimpinan. Melalui berbagai program kerja dan kegiatan sekolah, anggota OSIS dilatih untuk bertanggung jawab, berkomunikasi, mengambil keputusan, serta menyampaikan aspirasi siswa. OSIS juga berperan aktif dalam membantu pelaksanaan kegiatan sekolah, seperti peringatan hari besar, kegiatan sosial, perlombaan, dan acara kesiswaan lainnya.', 'media/loSZwPEkhw7vCx1TSZvt9DVSDIkmsvqNMouaaAw2.jpg', NULL, NULL, NULL, NULL, 1, 1, '2026-11-07 21:32:55', '2026-11-07 21:32:55', 'Admin 1'),
(24, 19, 'extracurricular', 'PMR (Palang Merah Remaja)', 'pmr-palang-merah-remaja-wuxgo', 'Kegiatan kepalangmerahan yang membentuk siswa agar peduli terhadap sesama, memiliki jiwa kemanusiaan, dan memahami pertolongan pertama.', 'PMR merupakan ekstrakurikuler yang memberikan pengetahuan dan keterampilan dasar dalam bidang kesehatan dan kemanusiaan. Anggota PMR mendapatkan pembelajaran mengenai pertolongan pertama, kesehatan remaja, kebersihan lingkungan, serta kesiapsiagaan menghadapi keadaan darurat. Kegiatan ini bertujuan menumbuhkan sikap peduli, sukarela, disiplin, dan tanggung jawab dalam membantu sesama.', 'media/g0XlwbdXaFrGGXE3YA1rjZoXdhdpqOGrPiFIv8SA.jpg', NULL, NULL, NULL, NULL, 1, 2, '2026-11-07 21:33:46', '2026-11-07 21:33:46', 'Admin 1'),
(25, 19, 'extracurricular', 'PRAMUKA', 'pramuka-ca12k', 'Kegiatan pendidikan karakter yang melatih kemandirian, kedisiplinan, kerja sama, dan keterampilan melalui aktivitas kepramukaan.', 'Pramuka merupakan kegiatan ekstrakurikuler yang bertujuan membentuk karakter siswa melalui berbagai aktivitas yang menarik, mendidik, dan menantang. Kegiatan meliputi latihan baris-berbaris, tali-temali, sandi, penjelajahan, perkemahan, serta keterampilan bertahan dan beradaptasi di alam. Melalui Pramuka, siswa dilatih menjadi pribadi yang mandiri, bertanggung jawab, disiplin, memiliki jiwa kepemimpinan, serta mampu bekerja sama dalam kelompok.', 'media/RxrrF44f0u7LchINNJ29uU7YBcuRfpTuuXic5B5W.jpg', NULL, NULL, NULL, NULL, 1, 3, '2026-11-07 21:34:43', '2026-11-07 21:34:43', 'Admin 1'),
(26, 19, 'extracurricular', 'KARAWITAN', 'karawitan-d8r7w', 'Kegiatan seni musik tradisional Jawa yang mengenalkan dan melestarikan budaya melalui permainan alat musik gamelan.', 'Karawitan merupakan ekstrakurikuler seni budaya yang berfokus pada pembelajaran musik tradisional Jawa. Siswa diperkenalkan dengan berbagai alat musik gamelan, seperti saron, bonang, kendang, gong, dan kenong. Melalui latihan rutin, siswa belajar memainkan alat musik secara harmonis, memahami irama, serta bekerja sama dalam menghasilkan pertunjukan musik tradisional. Kegiatan ini juga menjadi sarana untuk menumbuhkan kecintaan terhadap budaya daerah dan melestarikan warisan seni tradisional.', 'media/d6XgLphfQCCDucI2lxgkxeseOZReNyhM6JgHvWvi.jpg', NULL, NULL, NULL, NULL, 1, 4, '2026-11-07 21:35:30', '2026-11-07 21:35:30', 'Admin 1'),
(27, 19, 'extracurricular', 'TARI', 'tari-4bpnf', 'Kegiatan seni gerak yang mengembangkan kreativitas, ekspresi, keluwesan gerakan, dan kecintaan terhadap budaya.', 'Ekstrakurikuler tari merupakan kegiatan yang memberikan kesempatan kepada siswa untuk mengenal dan mempelajari berbagai jenis tarian tradisional maupun kreasi modern. Siswa dilatih memahami gerakan, irama, pola lantai, ekspresi, dan teknik dasar menari. Selain meningkatkan kreativitas dan kepercayaan diri, kegiatan ini juga menjadi wadah bagi siswa untuk mengembangkan bakat seni serta menampilkan hasil latihan dalam berbagai acara dan pertunjukan sekolah.', 'media/LAo80zYLh4fVDPZqdQJB8xzATS1lKNuwc7YmyXOR.jpg', NULL, NULL, NULL, NULL, 1, 5, '2026-11-07 21:36:30', '2026-11-07 21:36:30', 'Admin 1'),
(28, 19, 'extracurricular', 'SILAT', 'silat-sn5tm', 'Kegiatan pengembangan bakat dan kemampuan fisik melalui berbagai cabang olahraga untuk membentuk siswa yang sehat, disiplin, sportif, dan berprestasi.', '', 'media/MIz33WzaxBHlStRqkHTP2yaU8T8dKdotsEcyQqqW.jpg', NULL, NULL, NULL, NULL, 1, 6, '2026-11-07 21:37:46', '2026-11-07 21:37:46', 'Admin 1'),
(29, 19, 'extracurricular', 'KARATE', 'karate-vzgt5', 'Kegiatan pengembangan bakat dan kemampuan fisik melalui berbagai cabang olahraga untuk membentuk siswa yang sehat, disiplin, sportif, dan berprestasi.', '', 'media/JZTJFmZliSwJxV5veIEMiUosF9YDUm7GeUSL6MNp.jpg', NULL, NULL, NULL, NULL, 1, 7, '2026-11-07 21:38:06', '2026-11-07 21:38:06', 'Admin 1'),
(30, 19, 'extracurricular', 'BASKET', 'basket-s8vpy', 'Kegiatan pengembangan bakat dan kemampuan fisik melalui berbagai cabang olahraga untuk membentuk siswa yang sehat, disiplin, sportif, dan berprestasi.', '', 'media/lZlucIFiqjq6DvtLIjK4TquwcHlgM6aeXU1larJ5.jpg', NULL, NULL, NULL, NULL, 1, 8, '2026-11-07 21:38:24', '2026-11-07 21:38:24', 'Admin 1'),
(31, 19, 'extracurricular', 'VOLI', 'voli-heryx', 'Kegiatan pengembangan bakat dan kemampuan fisik melalui berbagai cabang olahraga untuk membentuk siswa yang sehat, disiplin, sportif, dan berprestasi.', '', 'media/QRDifu3uXicOBwrcsadwaRVD4e6jqgnfAuKIYHjL.jpg', NULL, NULL, NULL, NULL, 1, 9, '2026-11-07 21:38:45', '2026-11-07 21:38:45', 'Admin 1'),
(32, 19, 'extracurricular', 'SEPAK BOLA / FUTSAL', 'sepak-bola-futsal-0xlmb', 'Kegiatan pengembangan bakat dan kemampuan fisik melalui berbagai cabang olahraga untuk membentuk siswa yang sehat, disiplin, sportif, dan berprestasi.', '', 'media/5OtluhmEA9qOTLUqadC34B5NsDbK0t6e7XI2POvO.jpg', NULL, NULL, NULL, NULL, 1, 10, '2026-11-07 21:39:13', '2026-11-07 21:39:13', 'Admin 1'),
(33, 19, 'extracurricular', 'BOLA TANGAN', 'bola-tangan-lhhel', 'Kegiatan pengembangan bakat dan kemampuan fisik melalui berbagai cabang olahraga untuk membentuk siswa yang sehat, disiplin, sportif, dan berprestasi.', '', 'media/VtTSJRrQWSwDURZUishKrCgoKjduKFCLDlX2S862.jpg', NULL, NULL, NULL, NULL, 1, 11, '2026-11-07 21:39:30', '2026-11-07 21:39:30', 'Admin 1'),
(34, 19, 'extracurricular', 'PASKIBRAKA', 'paskibraka-ejl1u', 'Kegiatan yang melatih kedisiplinan, ketegasan, tanggung jawab, nasionalisme, dan keterampilan baris-berbaris.', '', 'media/83YD56M1Uxf9d68omeH0KLbeRfVhXNV0hhLtzbJR.jpg', NULL, NULL, NULL, NULL, 1, 12, '2026-11-07 21:40:15', '2026-11-07 21:40:15', 'Admin 1'),
(35, 19, 'extracurricular', 'BTQ (Baca Tulis Al-Qur''an)', 'btq-baca-tulis-al-quran-n87tw', 'Kegiatan pembelajaran membaca dan menulis Al-Qur''an untuk meningkatkan kemampuan, pemahaman, dan kecintaan terhadap Al-Qur''an.', '', 'media/JrjTLMUSNdA0FlMp65KRRhATfuHVupfGFcQDyIA4.jpg', NULL, NULL, NULL, NULL, 1, 13, '2026-11-07 21:45:10', '2026-11-07 21:45:10', 'Admin 1'),
(36, 19, 'extracurricular', 'PADUAN SUARA (PADUS)', 'paduan-suara-padus-4y1mx', 'Kegiatan seni vokal yang mengembangkan kemampuan bernyanyi, keharmonisan suara, kekompakan, dan kepercayaan diri.', '', 'media/WKYNnY0MaHuzQtWK5WcmX9xVhZLCKfkjVE5iATC6.jpg', NULL, NULL, NULL, NULL, 1, 14, '2026-11-07 21:45:45', '2026-11-07 21:45:45', 'Admin 1'),
(37, 19, 'extracurricular', 'OSN (Olimpiade Sains Nasional)', 'osn-olimpiade-sains-nasional-ce6xp', 'Kegiatan pengembangan kemampuan akademik yang mendorong siswa untuk berpikir kritis, kreatif, analitis, dan berprestasi dalam bidang sains.', '', 'media/NB3wXZafhP4YaSXADGdDsaWj47jAFTfuytqnIlcc.jpg', NULL, NULL, NULL, NULL, 1, 15, '2026-11-07 21:46:30', '2026-11-07 21:46:30', 'Admin 1'),
(38, 19, 'extracurricular', 'QADRAH', 'qadrah-xu3lc', 'Kegiatan pengembangan keterampilan dan kreativitas siswa dalam bidang seni kaligrafi serta penulisan huruf Arab yang bernilai seni dan religius.', '', 'media/zGEVm8vcdyHAnzQiTOztw5ruwMIG9JITFCNkjPJD.jpg', NULL, NULL, NULL, NULL, 1, 16, '2026-11-07 21:47:16', '2026-11-07 21:47:16', 'Admin 1'),
(39, 19, 'extracurricular', 'PKS (Patroli Keamanan Sekolah)', 'pks-patroli-keamanan-sekolah-948y8', 'Kegiatan yang membentuk siswa agar memiliki kedisiplinan, tanggung jawab, kepedulian, serta kesadaran terhadap keamanan dan ketertiban sekolah.', '', 'media/zolUcXekrRSZ0gdAx7o9RN3gDznejuDyVzrMNVsx.jpg', NULL, NULL, NULL, NULL, 1, 17, '2026-11-07 21:47:46', '2026-11-07 21:47:46', 'Admin 1'),
(41, 19, 'gallery', 'Upacara 17 Agustus', 'upacara-17-agustus-y0g4u', '', NULL, 'media/LPchbsk1l62T7hrgaM2EPXF9rLcOWLSURrFEuGW8.jpg', NULL, NULL, NULL, NULL, 1, 1, '2026-11-07 22:07:07', '2026-11-07 22:07:07', 'Admin 1'),
(42, 19, 'gallery', 'Gelar Karya P5 "Sampahku Inspirasi"', 'gelar-karya-p5-sampahku-inspirasi-r8a9q', '', NULL, 'media/0HgCu6S5yTHweEEhJf8ReWx5woUAE6Thpki1IlN7.jpg', NULL, NULL, NULL, NULL, 1, 2, '2026-11-07 22:07:58', '2026-11-07 22:07:58', 'Admin 1'),
(43, 19, 'gallery', 'Jumat Sehat', 'jumat-sehat-hu8yg', '', NULL, 'media/69AhiE28LkHEpaY03bgDdp0IxJ3j4OYo3539YDB0.jpg', NULL, NULL, NULL, NULL, 1, 3, '2026-11-07 22:08:51', '2026-11-07 22:08:51', 'Admin 1'),
(44, 19, 'gallery', 'Gelar Karya P5 "Tari"', 'gelar-karya-p5-tari-w0q3e', '', NULL, 'media/yTigDbyktkd5DGxOBXw50KnKZw8rHn35jETLixFS.jpg', NULL, NULL, NULL, NULL, 1, 4, '2026-11-07 22:09:29', '2026-11-07 22:09:29', 'Admin 1'),
(45, 19, 'gallery', 'Pemilihan Ketua Osis', 'pemilihan-ketua-osis-qilli', '', NULL, 'media/JK6AhXIJB8KRSU5MHe98KF1JtOq2bLX9zhVH2xk0.jpg', NULL, NULL, NULL, NULL, 1, 5, '2026-11-07 22:10:18', '2026-11-07 22:10:18', 'Admin 1');

INSERT INTO `media_assets` (`id`, `uploaded_by`, `path`, `mime_type`, `size`, `alt_text`, `caption`, `created_at`, `updated_at`) VALUES
(5, 1, 'school-photos/HV3DgwVmHfaVAITohSHfx4DjS3cGZLoiNmACJ93s.png', 'image/png', 143510, 'Foto lingkungan sekolah', 'Foto lingkungan sekolah', '2026-11-02 05:32:07', '2026-11-02 05:32:07'),
(6, 1, 'school-photos/9X3SEe1Y8TJkBWs3labNbckgq33DItZE2IEdMxq7.jpg', 'image/jpeg', 45020, 'Logo sekolah', 'Logo sekolah', '2026-11-02 05:36:13', '2026-11-02 05:36:13'),
(7, 1, 'school-photos/96kPi5G5ijoKndPRjCkVgsy4SgwnCCYaigypnc7B.png', 'image/png', 143510, 'Foto profil sekolah', 'Foto profil sekolah', '2026-11-02 05:41:59', '2026-11-02 05:41:59'),
(8, 1, 'school-photos/PGImFNky5RnkU5gnNI6csPKVowV5SjLvrOKUPWZC.jpg', 'image/jpeg', 45020, 'Foto kepala sekolah', 'Foto kepala sekolah', '2026-11-02 05:42:31', '2026-11-02 05:42:31'),
(9, 1, 'media/StuDQYdcsy6uU12PeNzkfRx4OiYghKQzo3Khlxj1.jpg', 'image/jpeg', 45020, '', '', '2026-11-02 05:51:38', '2026-11-02 05:51:38'),
(10, 1, 'media/dezkHz0j8UB6oPJe8vpOIJitCMIvETyw4nKx93mz.jpg', 'image/jpeg', 45020, '', '', '2026-11-02 05:51:50', '2026-11-02 05:51:50'),
(11, 1, 'media/wM98RIGGnkvsAwiWlc8VDC0mYLnpJXZ1f9q2NWNm.jpg', 'image/jpeg', 45020, '', '', '2026-11-02 05:52:01', '2026-11-02 05:52:01'),
(12, 1, 'media/9MGMLu1q4iOm37ONNCN4W5GTP0NDeg0LOzcAyqw7.jpg', 'image/jpeg', 45020, '', '', '2026-11-02 05:52:14', '2026-11-02 05:52:14'),
(13, 1, 'media/QBmjHu2CYtyYDdym1aYMInWz4zQclDhqSdtIsX81.jpg', 'image/jpeg', 45020, '', '', '2026-11-02 05:55:29', '2026-11-02 05:55:29'),
(25, 1, 'media/CbWfSVSYKa857ffVY9ZtdTgALFbn9Jq4ljL48KuO.jpg', 'image/jpeg', 45020, '', '', '2026-11-02 10:26:50', '2026-11-02 10:26:50'),
(27, 19, 'school-photos/principal/6ZYOC97a2gWt9AOPjYkqg4T0I8X2g0OrlDnXC6wc.jpg', 'image/jpeg', 84861, 'Foto kepala sekolah', 'Foto kepala sekolah', '2026-11-07 21:28:57', '2026-11-07 21:28:57'),
(28, 19, 'media/loSZwPEkhw7vCx1TSZvt9DVSDIkmsvqNMouaaAw2.jpg', 'image/jpeg', 256748, '', '', '2026-11-07 21:32:55', '2026-11-07 21:32:55'),
(29, 19, 'media/g0XlwbdXaFrGGXE3YA1rjZoXdhdpqOGrPiFIv8SA.jpg', 'image/jpeg', 179684, '', '', '2026-11-07 21:33:46', '2026-11-07 21:33:46'),
(30, 19, 'media/RxrrF44f0u7LchINNJ29uU7YBcuRfpTuuXic5B5W.jpg', 'image/jpeg', 125483, '', '', '2026-11-07 21:34:43', '2026-11-07 21:34:43'),
(31, 19, 'media/d6XgLphfQCCDucI2lxgkxeseOZReNyhM6JgHvWvi.jpg', 'image/jpeg', 239103, '', '', '2026-11-07 21:35:30', '2026-11-07 21:35:30'),
(32, 19, 'media/LAo80zYLh4fVDPZqdQJB8xzATS1lKNuwc7YmyXOR.jpg', 'image/jpeg', 206694, '', '', '2026-11-07 21:36:30', '2026-11-07 21:36:30'),
(33, 19, 'media/MIz33WzaxBHlStRqkHTP2yaU8T8dKdotsEcyQqqW.jpg', 'image/jpeg', 302195, '', '', '2026-11-07 21:37:46', '2026-11-07 21:37:46'),
(34, 19, 'media/JZTJFmZliSwJxV5veIEMiUosF9YDUm7GeUSL6MNp.jpg', 'image/jpeg', 256858, '', '', '2026-11-07 21:38:06', '2026-11-07 21:38:06'),
(35, 19, 'media/lZlucIFiqjq6DvtLIjK4TquwcHlgM6aeXU1larJ5.jpg', 'image/jpeg', 297402, '', '', '2026-11-07 21:38:24', '2026-11-07 21:38:24'),
(36, 19, 'media/QRDifu3uXicOBwrcsadwaRVD4e6jqgnfAuKIYHjL.jpg', 'image/jpeg', 242782, '', '', '2026-11-07 21:38:45', '2026-11-07 21:38:45'),
(37, 19, 'media/5OtluhmEA9qOTLUqadC34B5NsDbK0t6e7XI2POvO.jpg', 'image/jpeg', 215397, '', '', '2026-11-07 21:39:13', '2026-11-07 21:39:13'),
(38, 19, 'media/VtTSJRrQWSwDURZUishKrCgoKjduKFCLDlX2S862.jpg', 'image/jpeg', 184917, '', '', '2026-11-07 21:39:30', '2026-11-07 21:39:30'),
(39, 19, 'media/83YD56M1Uxf9d68omeH0KLbeRfVhXNV0hhLtzbJR.jpg', 'image/jpeg', 332260, '', '', '2026-11-07 21:40:15', '2026-11-07 21:40:15'),
(40, 19, 'media/JrjTLMUSNdA0FlMp65KRRhATfuHVupfGFcQDyIA4.jpg', 'image/jpeg', 133674, '', '', '2026-11-07 21:45:10', '2026-11-07 21:45:10'),
(41, 19, 'media/WKYNnY0MaHuzQtWK5WcmX9xVhZLCKfkjVE5iATC6.jpg', 'image/jpeg', 120743, '', '', '2026-11-07 21:45:45', '2026-11-07 21:45:45'),
(42, 19, 'media/NB3wXZafhP4YaSXADGdDsaWj47jAFTfuytqnIlcc.jpg', 'image/jpeg', 156539, '', '', '2026-11-07 21:46:30', '2026-11-07 21:46:30'),
(43, 19, 'media/zGEVm8vcdyHAnzQiTOztw5ruwMIG9JITFCNkjPJD.jpg', 'image/jpeg', 217321, '', '', '2026-11-07 21:47:16', '2026-11-07 21:47:16'),
(44, 19, 'media/zolUcXekrRSZ0gdAx7o9RN3gDznejuDyVzrMNVsx.jpg', 'image/jpeg', 202581, '', '', '2026-11-07 21:47:46', '2026-11-07 21:47:46'),
(46, 19, 'media/LPchbsk1l62T7hrgaM2EPXF9rLcOWLSURrFEuGW8.jpg', 'image/jpeg', 265260, '', '', '2026-11-07 22:07:07', '2026-11-07 22:07:07'),
(47, 19, 'media/0HgCu6S5yTHweEEhJf8ReWx5woUAE6Thpki1IlN7.jpg', 'image/jpeg', 234321, '', '', '2026-11-07 22:07:58', '2026-11-07 22:07:58'),
(48, 19, 'media/69AhiE28LkHEpaY03bgDdp0IxJ3j4OYo3539YDB0.jpg', 'image/jpeg', 196836, '', '', '2026-11-07 22:08:51', '2026-11-07 22:08:51'),
(49, 19, 'media/yTigDbyktkd5DGxOBXw50KnKZw8rHn35jETLixFS.jpg', 'image/jpeg', 240784, '', '', '2026-11-07 22:09:29', '2026-11-07 22:09:29'),
(50, 19, 'media/JK6AhXIJB8KRSU5MHe98KF1JtOq2bLX9zhVH2xk0.jpg', 'image/jpeg', 240450, '', '', '2026-11-07 22:10:18', '2026-11-07 22:10:18'),
(51, 14, 'media/M5SgFxEbj239NgmCdodUcrVTNQEoawvBwJA3CMe7.png', 'image/png', 82846, 'tes', '', '2026-11-08 12:16:11', '2026-11-08 12:16:11'),
(52, 14, 'media/FeksbGShTMxP8hbVELfz7BFXVd8d9RL246XEgeUH.png', 'image/png', 61897, 'tesssttt', '', '2026-11-08 12:20:21', '2026-11-08 12:20:21');

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_10_29_000000_add_role_and_active_to_users_table', 1),
(5, '2026_10_29_000001_create_categories_table', 1),
(6, '2026_10_29_000002_create_articles_table', 1),
(7, '2026_10_29_000003_create_content_entries_table', 1),
(8, '2026_10_29_000004_create_media_settings_activity_messages_tables', 1),
(9, '2026_10_29_000006_create_spmb_tables', 1),
(10, '2026_10_29_000007_add_status_to_spmb_settings_table', 1),
(11, '2026_10_29_000008_create_spmb_photos_table', 1),
(12, '2026_11_01_074111_create_sessions_table', 2),
(13, '2026_11_03_000001_add_usernames_and_account_session_locks', 3),
(14, '2026_11_03_000002_preserve_content_authors_when_users_are_deleted', 4),
(15, '2026_11_08_000001_add_links_and_poster_caption_to_spmb_settings', 5);

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('gn4SktjnCTs6DKTonxQuEvjKKEGKtYRNr07FE79i', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:155.0) Gecko/20100101 Firefox/155.0', 'eyJfdG9rZW4iOiJlVHh3UkxOQTF1Uk1WT3VndVE5UGtmRnF2RThQOUFyVlRjaEt0N3Q3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794112706),
('1nvOR6fIRoDyWcZHtyVI8551vEFYiGZpLibnV1jo', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJGejRJdG9OVmxYTGxLdWJtYVBCOHlUcmEyWUpQQTQ0eWNPVnFtbTNaIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJ1cmwiOnsiaW50ZW5kZWQiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvYWRtaW4ifX0=', 1794114875),
('N8nDJHj2cCny9j6jTlB5G8yaaD1hlqDlHBcGv6gL', NULL, '127.0.0.1', 'curl/8.5.0', 'eyJfdG9rZW4iOiJXdjdLS3lDeWt0elJab0pSZ1RSbGhPR0Z4MVN1Q1Q2bFI1SHFXcDJFIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMTdcL2FkbWluIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAxN1wvYWRtaW4iLCJyb3V0ZSI6ImFkbWluLnJvb3QifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1794114802),
('MRzIcuOGQi2zt2hprv1BsgX4kwsLsO9cmS71Kz45', NULL, '127.0.0.1', 'curl/8.5.0', 'eyJfdG9rZW4iOiJpbnhxZHAwSGpqbmloOEIxTGVHSGlEWmtocEhVUXZNVnIwWDJyQUd1IiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMTdcL2FkbWluIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAxN1wvYWRtaW4iLCJyb3V0ZSI6ImFkbWluLnJvb3QifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1794114802),
('SIsfeoBszwX85i3kUrK4dc9ghRSu3D3rlvJYwZrj', NULL, '127.0.0.1', 'curl/8.5.0', 'eyJfdG9rZW4iOiJxOEZhbkYyT0JRaXFtbVphUTZhOU1QSGJaR25ENlVHRUNXaUJMeXJvIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMTdcL2FkbWluXC9kYXNoYm9hcmQifSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDE3XC9hZG1pblwvZGFzaGJvYXJkIiwicm91dGUiOiJhZG1pbi5kYXNoYm9hcmQifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1794114802),
('pfKNzE3SPJP3jbCtn6MiPrDn95rW353vMXvXHbA7', NULL, '127.0.0.1', 'curl/8.5.0', 'eyJfdG9rZW4iOiJrajhXMXo0SkFLdkZkU2xjVmNZdTVXVW9xUkFzQUFKcWJUYUxwcHllIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDE3XC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1794114802),
('PcqYSNEtgtFxcPjg8glS0DTdvCAS8VIT7w7JIWAb', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI0RUZrTm5kV1Z3Y1hCc1JYZE9DQVlwcnZzdVpQd3FWNGROQ1I1YW5vIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJ1cmwiOnsiaW50ZW5kZWQiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvZ3VydVwvZGFzaGJvYXJkIn19', 1794115363),
('8XTklEMW5EkKZYmbvdSp9X0m6hzOdt0Hu0jGatCm', 19, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJxTEZXSVNLU0pRQ01obWtBakU0OWpzNktIWmhzNzRPOTcybVNuNUVOIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9kYXNoYm9hcmQiLCJyb3V0ZSI6ImFkbWluLmRhc2hib2FyZCJ9LCJ1cmwiOnsiaW50ZW5kZWQiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvZ3VydVwvZGFzaGJvYXJkIn0sImFjY291bnRfc2Vzc2lvbl9sb2NrIjoiMGVjNDAyNDctNmNhMC00Y2E5LTk4ZTItOTk2ZDM3YWJiODljIiwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjE5LCJwYXNzd29yZF9oYXNoX3dlYiI6ImI2MzllMWRhYzNjOTlhOTZmMjVmMWVjMTQzZmZjYTE1NzJmNTg1ZDQ4YzMwMGRmN2M2MGQ0MzMwYjAzNmE3ZTQifQ==', 1794120783),
('YZmHILk24227TOhWlNEnLL6fqP3oAyJ5Oefm4aqW', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJFR3JXQzl1VW9uRlI5bXBEZHFvMGRJcEJTWkZMbEVoOWg0MllYMTFVIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAxXC9rb250YWsiLCJyb3V0ZSI6ImNvbnRhY3QifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1794119779),
('wncPXwObhyGdFDKYdEUPPYGt2R9HZR0eDVSJeCin', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIxNDBhWklWTUtCb2Z0WEZnOFFRSzBuVFRYY2doaDhFalcwaWNOS05xIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAxXC9pbmZvcm1hc2lcL3RlcyIsInJvdXRlIjoiaW5mb3JtYXRpb24uYXJ0aWNsZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794119780),
('PU438TlmkRaJZWlJzDEUpWBVEEojrnmK6M55FLfb', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI2ZTdENmdkMVlaTFFJSlczc1M3c1pwaHRMZmlBWmlEcEJTbjVvaXV5IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAxXC9pbmZvcm1hc2lcL3RlcyIsInJvdXRlIjoiaW5mb3JtYXRpb24uYXJ0aWNsZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1794119780),
('1Amn2nLOfOIt7ZdfOuDNUl81OyVpNahnjjwGFY69', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/157.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIybnNrQWJwb1VVNkprQjhUVVNuT3UyOGh6Y1pUc3BIYklzN09mcXRhIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAxIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1794119806);

INSERT INTO `site_settings` (`key`, `value`, `created_at`, `updated_at`) VALUES
('hero_photo_path', '"school-photos/HV3DgwVmHfaVAITohSHfx4DjS3cGZLoiNmACJ93s.png"', '2026-11-02 05:32:07', '2026-11-02 05:32:07'),
('school_logo_path', '"school-photos/9X3SEe1Y8TJkBWs3labNbckgq33DItZE2IEdMxq7.jpg"', '2026-11-02 05:36:13', '2026-11-02 05:36:13'),
('school_name', '"SMPN 1 GONDANG"', '2026-11-02 05:36:17', '2026-11-02 05:50:57'),
('principal', '"Drs. Bambang Ismawan, M.M."', '2026-11-02 05:36:17', '2026-11-02 05:50:57'),
('history', '"SMP Negeri 1 Gondang Tulungagung merupakan lembaga pendidikan yang berkomitmen mencetak generasi muda yang cerdas, berprestasi, berkarakter, dan berakhlak mulia. Dengan lingkungan belajar yang nyaman dan kondusif, sekolah terus mengembangkan potensi peserta didik melalui pendidikan berkualitas, kreativitas, kedisiplinan, serta pengembangan bakat dan minat."', '2026-11-02 05:36:17', '2026-11-02 05:50:57'),
('vision', '"visi sekolah"', '2026-11-02 05:36:17', '2026-11-02 05:50:57'),
('mission', '"misi 1\\r\\nmisi 2\\r\\nmisi 3"', '2026-11-02 05:36:17', '2026-11-02 05:50:57'),
('principal_greeting', '"isi sambutan kepala sekolah"', '2026-11-02 05:36:17', '2026-11-02 05:50:57'),
('profile_photo_path', '"school-photos/96kPi5G5ijoKndPRjCkVgsy4SgwnCCYaigypnc7B.png"', '2026-11-02 05:41:59', '2026-11-02 05:41:59'),
('principal_photo_path', '"school-photos/principal/6ZYOC97a2gWt9AOPjYkqg4T0I8X2g0OrlDnXC6wc.jpg"', '2026-11-02 05:42:31', '2026-11-07 21:28:57'),
('address', '"WRFX+J7J, Babakan, Gondang, Kec. Gondang, Kabupaten Tulungagung, Jawa Timur 66263"', '2026-11-02 10:15:30', '2026-11-02 10:15:30'),
('phone', '"0813-3229-4556"', '2026-11-02 10:15:30', '2026-11-08 13:14:26'),
('email', '"smpn1gondangtulungagung@gmail.com"', '2026-11-02 10:15:30', '2026-11-02 10:15:30'),
('office_hours', '"07.00 - 13.00"', '2026-11-02 10:15:30', '2026-11-02 10:15:30'),
('hero_label', '"Website resmi sekolah"', '2026-11-03 03:26:50', '2026-11-03 03:29:04'),
('hero_title', '"Selamat datang di SMPN 1 GONDANG"', '2026-11-03 03:26:50', '2026-11-03 03:29:04'),
('hero_description', '"Ruang informasi sekolah untuk mengenal lingkungan, program, kegiatan, dan layanan SMPN 1 Gondang."', '2026-11-03 03:26:50', '2026-11-03 03:29:04'),
('hero_photo_position', '"center"', '2026-11-03 03:26:50', '2026-11-03 03:29:04'),
('school_tagline', 'null', '2026-11-03 04:44:02', '2026-11-08 13:43:28'),
('footer_description', '"Sekolah yang mendampingi peserta didik untuk belajar, tumbuh, dan berprestasi."', '2026-11-08 13:12:45', '2026-11-08 13:12:45'),
('footer_copyright_year', '"2026"', '2026-11-08 13:12:45', '2026-11-08 13:12:45'),
('footer_copyright_name', '"SMPN 1 GONDANG"', '2026-11-08 13:12:45', '2026-11-08 13:12:45'),
('footer_copyright_note', 'null', '2026-11-08 13:12:45', '2026-11-08 13:43:28'),
('footer_navigation', '[{"label":"Beranda","url":"/#beranda"},{"label":"Profil Sekolah","url":"/#profil"},{"label":"Akademik","url":"/#akademik"},{"label":"Pengumuman","url":"/#pengumuman"},{"label":"Ekstrakurikuler","url":"/#ekstrakurikuler"},{"label":"Galeri","url":"/#galeri"}]', '2026-11-08 13:12:45', '2026-11-08 13:12:45'),
('footer_social', '[{"label":"Instagram","url":"https://www.instagram.com/smp1gondang/"},{"label":"TikTok","url":"https://www.tiktok.com/@s1nagagondang"},{"label":"Facebook","url":"https://www.facebook.com/share/1HpHaBebbb/"},{"label":"YouTube","url":"https://youtube.com/@smpn1gondang432"}]', '2026-11-08 13:12:45', '2026-11-08 13:43:28'),
('address_city', 'null', '2026-11-08 13:43:28', '2026-11-08 13:43:28'),
('address_region', 'null', '2026-11-08 13:43:28', '2026-11-08 13:43:28'),
('address_postal_code', 'null', '2026-11-08 13:43:28', '2026-11-08 13:43:28'),
('phone_alternative', 'null', '2026-11-08 13:43:28', '2026-11-08 13:43:28'),
('footer_social_configured', 'true', '2026-11-08 13:43:28', '2026-11-08 13:43:28');

INSERT INTO `spmb_settings` (`id`, `title`, `school_year`, `introduction`, `schedule`, `requirements`, `steps`, `documents`, `quota`, `fee_information`, `registration_url`, `poster_path`, `published`, `created_at`, `updated_at`, `status`, `important_links`, `poster_caption`) VALUES
(1, 'Penerimaan Murid Baru', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2026-11-07 22:12:55', '2026-11-07 22:12:55', 'preparation', NULL, NULL);

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `active`, `username`) VALUES
(13, 'max', 'maxverstappen@nia.com', NULL, '$2y$12$aONPqVUNnFp73y5c3gaHL.wibBAYpK2UcPBycLdlppc5ET9ag2kPe', NULL, '2026-11-03 10:15:02', '2026-11-03 10:15:02', 'teacher', 1, 'max'),
(14, 'Guru 1', 'guru1@sinaga.local', NULL, '$2y$12$vvZRSWPqRv6LicEX9g8QGeK4Cry/rnFngS.FUjPQ0oNauwh4/E1iS', NULL, '2026-11-03 08:27:22', '2026-11-03 08:27:22', 'teacher', 1, 'guru1'),
(15, 'Guru 2', 'guru2@sinaga.local', NULL, '$2y$12$zw6svqa06Wt.yQxusguoueQHJ7KlH.3PPFJ9n/z2CGBlE9KwStrPW', NULL, '2026-11-03 08:27:23', '2026-11-03 08:27:23', 'teacher', 1, 'guru2'),
(16, 'Guru 3', 'guru3@sinaga.local', NULL, '$2y$12$bDaIDt.DoAXCYnXbkUkMm.OFjpf9rYs0Hfwmh/OADWMU9LEPTP7Py', NULL, '2026-11-03 08:27:23', '2026-11-03 08:27:23', 'teacher', 1, 'guru3'),
(17, 'Guru 4', 'guru4@sinaga.local', NULL, '$2y$12$bPcbLiBqmFod4Bjn7NfVlOgVmJls3AT8AnG2sFwgIoXuWsaFhYtD.', NULL, '2026-11-03 08:27:24', '2026-11-03 08:27:24', 'teacher', 1, 'guru4'),
(18, 'Guru 5', 'guru5@sinaga.local', NULL, '$2y$12$jWCinAzeKlcbT.4RnGGB4.rG0/4GRY57lu.F/shKDUl6Zshj./QVq', NULL, '2026-11-03 08:27:24', '2026-11-03 08:27:24', 'teacher', 1, 'guru5'),
(19, 'Admin 1', 'admin1@sinaga.local', NULL, '$2y$12$rQBKBdFJTsrvXsDpQ9qniO3Ypf3uyZjhLuUGSAjKc.HwHg8weGK.a', NULL, '2026-11-03 08:27:24', '2026-11-03 08:27:24', 'admin', 1, 'admin1'),
(20, 'Admin 2', 'admin2@sinaga.local', NULL, '$2y$12$IaNKVfGzAF9bUxl99bV3GO7WXhV1mGvSDAzvJwcvW.0npKkzVhg7m', NULL, '2026-11-03 08:27:25', '2026-11-03 08:27:25', 'admin', 1, 'admin2');

-- Normalize legacy orphaned optional user references to match ON DELETE SET NULL.
UPDATE `media_assets` SET `uploaded_by`=NULL WHERE `uploaded_by` IS NOT NULL AND `uploaded_by` NOT IN (SELECT `id` FROM `users`);
UPDATE `content_entries` SET `author_id`=NULL WHERE `author_id` IS NOT NULL AND `author_id` NOT IN (SELECT `id` FROM `users`);
SET FOREIGN_KEY_CHECKS=1;
