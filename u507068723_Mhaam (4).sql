-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- مضيف: 127.0.0.1:3306
-- وقت الجيل: 07 مايو 2026 الساعة 04:56
-- إصدار الخادم: 11.8.6-MariaDB-log
-- نسخة PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- قاعدة بيانات: `u507068723_Mhaam`
--

-- --------------------------------------------------------

--
-- بنية الجدول `accountability_records`
--

CREATE TABLE `accountability_records` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `record_date` date NOT NULL,
  `acc_type` enum('absence','late','violation','other') NOT NULL DEFAULT 'absence',
  `violation_details` text DEFAULT NULL,
  `teacher_response` text DEFAULT NULL,
  `principal_decision` text DEFAULT NULL,
  `status` enum('pending','responded','resolved') DEFAULT 'pending',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `absence_date` date DEFAULT NULL COMMENT 'تاريخ الغياب المحدد',
  `absence_days` int(11) DEFAULT 1 COMMENT 'عدد أيام الغياب',
  `late_minutes` int(11) DEFAULT NULL COMMENT 'عدد دقائق التأخير',
  `template_type` enum('first_warning','second_warning','final_warning','deduction') DEFAULT 'first_warning',
  `form_type` enum('notice_late','deduct_hours','absence_query','deduct_absence') DEFAULT 'absence_query' COMMENT 'نموذج 18=notice_late / 19=deduct_hours / 20=absence_query / 21=deduct_absence',
  `absence_from` date DEFAULT NULL,
  `absence_to` date DEFAULT NULL,
  `deduct_days` decimal(5,2) DEFAULT 0.00 COMMENT 'أيام الحسم',
  `teacher_excuse` text DEFAULT NULL COMMENT 'عذر المعلم',
  `principal_action` enum('excuse_accepted','excuse_rejected','deduct','warning') DEFAULT NULL COMMENT 'قرار المدير'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `accountability_records`
--

INSERT INTO `accountability_records` (`id`, `school_id`, `teacher_id`, `record_date`, `acc_type`, `violation_details`, `teacher_response`, `principal_decision`, `status`, `created_by`, `created_at`, `updated_at`, `absence_date`, `absence_days`, `late_minutes`, `template_type`, `form_type`, `absence_from`, `absence_to`, `deduct_days`, `teacher_excuse`, `principal_action`) VALUES
(2, 2, 12, '2026-04-26', 'absence', '', NULL, NULL, 'pending', 2, '2026-04-26 15:31:08', '2026-04-26 15:31:08', NULL, 1, NULL, 'first_warning', 'absence_query', NULL, NULL, 0.00, NULL, NULL),
(3, 2, 14, '2026-04-26', 'late', '', NULL, NULL, 'pending', 2, '2026-04-26 20:34:49', '2026-04-26 20:34:49', '2026-04-26', 1, 15, 'first_warning', 'absence_query', NULL, NULL, 0.00, NULL, NULL),
(4, 2, 2, '2026-05-02', 'absence', NULL, NULL, NULL, 'pending', 2, '2026-05-02 14:55:27', '2026-05-02 14:55:27', '2026-05-02', 1, NULL, 'first_warning', 'absence_query', NULL, NULL, 0.00, NULL, NULL),
(5, 2, 8, '2026-05-03', 'late', '', NULL, NULL, 'pending', 2, '2026-05-03 04:15:56', '2026-05-03 04:15:56', '2026-05-03', 1, 15, 'first_warning', 'notice_late', NULL, NULL, 0.00, NULL, NULL),
(6, 2, 8, '2026-05-03', 'late', '', NULL, NULL, 'pending', 2, '2026-05-03 05:22:23', '2026-05-03 05:22:23', '2026-05-03', 1, 15, 'first_warning', 'notice_late', NULL, NULL, 1.00, '', NULL),
(7, 2, 3, '2026-05-03', 'late', '', NULL, NULL, 'pending', 2, '2026-05-03 07:07:33', '2026-05-03 07:07:33', '2026-05-03', 1, 15, 'first_warning', 'notice_late', NULL, NULL, 0.00, NULL, NULL),
(8, 2, 9, '2026-05-04', 'late', '', '', '', 'responded', 2, '2026-05-04 05:28:29', '2026-05-04 08:37:30', '2026-05-04', 1, 15, 'first_warning', 'notice_late', NULL, NULL, 0.00, 'ت', 'excuse_rejected'),
(9, 2, 12, '2026-05-04', 'late', '', NULL, NULL, 'pending', 2, '2026-05-04 05:31:59', '2026-05-04 05:31:59', '2026-05-04', 1, 15, 'first_warning', 'notice_late', NULL, NULL, 0.00, NULL, NULL),
(10, 2, 14, '2026-05-04', 'late', '', NULL, NULL, 'pending', 2, '2026-05-04 05:32:05', '2026-05-04 05:32:05', '2026-05-04', 1, 15, 'first_warning', 'notice_late', NULL, NULL, 0.00, NULL, NULL);

-- --------------------------------------------------------

--
-- بنية الجدول `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `activity_log`
--

INSERT INTO `activity_log` (`id`, `school_id`, `user_id`, `action`, `details`, `ip_address`, `created_at`) VALUES
(1, 0, 1, 'update_plan', 'تحديث خطة #2', '2001:16a4:226:1125:6dad:6084:90a7:343', '2026-04-26 05:44:02'),
(2, 0, 1, 'update_plan', 'تحديث خطة #3', '2001:16a4:226:1125:6dad:6084:90a7:343', '2026-04-26 05:44:17'),
(3, 0, 1, 'delete_plan', 'حذف خطة: مجاني', '2001:16a4:226:1125:6dad:6084:90a7:343', '2026-04-26 05:52:26'),
(4, 0, 1, 'update_plan', 'تحديث خطة #2 — أساسي — 29.00 SAR', '2001:16a4:226:1125:6dad:6084:90a7:343', '2026-04-26 05:52:58'),
(5, 1, 1, 'تعطيل_school', 'تعطيل: مسلمة بن عبدالملك', '2001:16a4:226:1125:6dad:6084:90a7:343', '2026-04-26 05:53:17'),
(6, 2, 1, 'change_plan', 'خطة مسلمة بن عبدالملك ← premium', '2001:16a4:226:1125:6dad:6084:90a7:343', '2026-04-26 05:53:29'),
(7, 2, 3, 'update_sub', 'تاريخ الانتهاء←2026-05-03', NULL, '2026-05-03 05:21:27'),
(8, 2, 3, 'update_sub', 'تاريخ الانتهاء←2026-11-03', NULL, '2026-05-03 05:21:37'),
(9, 2, 3, 'update_sub', 'تاريخ الانتهاء←2026-12-03', NULL, '2026-05-03 05:21:43'),
(10, 2, 3, 'update_sub', 'تاريخ الانتهاء←2026-12-31', NULL, '2026-05-03 05:21:46'),
(11, 4, 0, 'register', 'تسجيل مدرسة جديدة — أساسي', NULL, '2026-05-03 05:49:11'),
(12, 5, 0, 'register', 'تسجيل مدرسة جديدة — مميز', NULL, '2026-05-03 05:58:01'),
(13, 6, 0, 'register', 'تسجيل — مجاني', NULL, '2026-05-07 04:07:13');

-- --------------------------------------------------------

--
-- بنية الجدول `daily_attendance`
--

CREATE TABLE `daily_attendance` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `record_date` date NOT NULL,
  `status` enum('present','absent','late','excused') DEFAULT 'present',
  `notes` text DEFAULT NULL,
  `recorded_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `daily_attendance`
--

INSERT INTO `daily_attendance` (`id`, `school_id`, `teacher_id`, `record_date`, `status`, `notes`, `recorded_by`, `created_at`) VALUES
(22, 2, 2, '2026-04-26', 'present', NULL, 2, '2026-04-26 15:29:29'),
(27, 2, 3, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:52:48'),
(33, 2, 4, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:22'),
(34, 2, 5, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:40'),
(35, 2, 6, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:41'),
(36, 2, 7, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:42'),
(37, 2, 8, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:43'),
(38, 2, 9, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:46'),
(39, 2, 10, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:47'),
(40, 2, 11, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:48'),
(45, 2, 12, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:53:57'),
(46, 2, 15, '2026-04-26', 'absent', NULL, 2, '2026-04-26 18:54:01'),
(48, 2, 14, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:54:03'),
(49, 2, 13, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:54:05'),
(50, 2, 16, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:54:11'),
(51, 2, 17, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:54:12'),
(52, 2, 18, '2026-04-26', 'present', NULL, 2, '2026-04-26 18:54:12'),
(58, 2, 2, '2026-04-30', 'present', 'وقت البصمة: 6:43', 2, '2026-04-26 20:33:18'),
(63, 2, 2, '2026-05-02', 'present', NULL, 2, '2026-05-02 14:55:27'),
(64, 2, 2, '2026-05-03', 'present', NULL, 2, '2026-05-03 04:15:35'),
(65, 2, 4, '2026-05-03', 'present', NULL, 2, '2026-05-03 04:15:36'),
(66, 2, 5, '2026-05-03', 'present', NULL, 2, '2026-05-03 04:15:40'),
(67, 2, 6, '2026-05-03', 'present', NULL, 2, '2026-05-03 04:15:42'),
(68, 2, 7, '2026-05-03', 'present', NULL, 2, '2026-05-03 04:15:44'),
(69, 2, 8, '2026-05-03', 'late', NULL, 2, '2026-05-03 04:15:56'),
(70, 2, 3, '2026-05-03', 'late', NULL, 2, '2026-05-03 07:07:33'),
(72, 2, 9, '2026-05-03', 'present', NULL, 2, '2026-05-03 08:08:26'),
(73, 2, 10, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:10'),
(74, 2, 12, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:12'),
(75, 2, 13, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:14'),
(76, 2, 14, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:16'),
(77, 2, 16, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:18'),
(78, 2, 17, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:20'),
(79, 2, 18, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:22'),
(80, 2, 15, '2026-05-03', 'present', NULL, 2, '2026-05-03 15:23:33'),
(82, 2, 2, '2026-05-04', 'present', 'وقت البصمة: 8:06', 2, '2026-05-04 05:26:45'),
(83, 2, 3, '2026-05-04', 'present', 'وقت البصمة: 6:40', 2, '2026-05-04 05:26:45'),
(84, 2, 4, '2026-05-04', 'present', 'وقت البصمة: 6:42', 2, '2026-05-04 05:26:45'),
(85, 2, 5, '2026-05-04', 'present', 'وقت البصمة: 6:33', 2, '2026-05-04 05:26:45'),
(86, 2, 6, '2026-05-04', 'present', 'وقت البصمة: 7:07', 2, '2026-05-04 05:26:45'),
(87, 2, 7, '2026-05-04', 'present', 'وقت البصمة: 6:20', 2, '2026-05-04 05:26:45'),
(88, 2, 8, '2026-05-04', 'present', 'وقت البصمة: 7:01', 2, '2026-05-04 05:26:45'),
(89, 2, 9, '2026-05-04', 'present', 'وقت البصمة: 7:42', 2, '2026-05-04 05:26:45'),
(90, 2, 10, '2026-05-04', 'present', 'وقت البصمة: 6:50', 2, '2026-05-04 05:26:45'),
(91, 2, 12, '2026-05-04', 'present', 'وقت البصمة: 6:29', 2, '2026-05-04 05:26:45'),
(92, 2, 13, '2026-05-04', 'present', 'وقت البصمة: 6:36', 2, '2026-05-04 05:26:45'),
(93, 2, 14, '2026-05-04', 'present', 'وقت البصمة: 6:46', 2, '2026-05-04 05:26:45'),
(94, 2, 15, '2026-05-04', 'present', 'وقت البصمة: 6:41', 2, '2026-05-04 05:26:45'),
(95, 2, 16, '2026-05-04', 'present', 'وقت البصمة: 6:29', 2, '2026-05-04 05:26:45'),
(96, 2, 17, '2026-05-04', 'present', 'وقت البصمة: 6:25', 2, '2026-05-04 05:26:45'),
(97, 2, 18, '2026-05-04', 'present', 'وقت البصمة: 6:29', 2, '2026-05-04 05:26:45'),
(101, 2, 2, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(102, 2, 3, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(103, 2, 4, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(104, 2, 5, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(105, 2, 6, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(106, 2, 7, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(107, 2, 8, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(108, 2, 9, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(109, 2, 10, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(110, 2, 12, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(111, 2, 13, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(112, 2, 14, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(113, 2, 15, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(114, 2, 16, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(115, 2, 17, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(116, 2, 18, '2026-05-01', 'present', NULL, 2, '2026-05-04 05:58:35'),
(117, 2, 2, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(118, 2, 3, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(119, 2, 4, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(120, 2, 5, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(121, 2, 6, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(122, 2, 7, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(123, 2, 8, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(124, 2, 9, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(125, 2, 10, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(126, 2, 12, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(127, 2, 13, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(128, 2, 14, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(129, 2, 15, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(130, 2, 16, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(131, 2, 17, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(132, 2, 18, '2026-04-29', 'present', NULL, 2, '2026-05-04 05:58:38'),
(133, 2, 2, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(134, 2, 3, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(135, 2, 4, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(136, 2, 5, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(137, 2, 6, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(138, 2, 7, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(139, 2, 8, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(140, 2, 9, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(141, 2, 10, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(142, 2, 12, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(143, 2, 13, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(144, 2, 14, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(145, 2, 15, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(146, 2, 16, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(147, 2, 17, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(148, 2, 18, '2026-04-28', 'present', NULL, 2, '2026-05-04 05:58:39'),
(149, 2, 2, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(150, 2, 3, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(151, 2, 4, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(152, 2, 5, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(153, 2, 6, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(154, 2, 7, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(155, 2, 8, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(156, 2, 9, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(157, 2, 10, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(158, 2, 12, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(159, 2, 13, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(160, 2, 14, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(161, 2, 15, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(162, 2, 16, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(163, 2, 17, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(164, 2, 18, '2026-04-27', 'present', NULL, 2, '2026-05-04 05:58:40'),
(166, 2, 3, '2026-04-30', 'present', 'وقت البصمة: 6:30', 2, '2026-05-04 06:16:28'),
(167, 2, 4, '2026-04-30', 'present', 'وقت البصمة: 6:43', 2, '2026-05-04 06:16:28'),
(168, 2, 5, '2026-04-30', 'present', 'وقت البصمة: 6:32', 2, '2026-05-04 06:16:28'),
(169, 2, 6, '2026-04-30', 'present', 'وقت البصمة: 7:08', 2, '2026-05-04 06:16:28'),
(170, 2, 7, '2026-04-30', 'present', 'وقت البصمة: 6:18', 2, '2026-05-04 06:16:28'),
(171, 2, 8, '2026-04-30', 'present', 'وقت البصمة: 7:40', 2, '2026-05-04 06:16:28'),
(172, 2, 9, '2026-04-30', 'present', 'وقت البصمة: 6:25', 2, '2026-05-04 06:16:28'),
(173, 2, 10, '2026-04-30', 'present', 'وقت البصمة: 6:48', 2, '2026-05-04 06:16:28'),
(174, 2, 12, '2026-04-30', 'present', 'وقت البصمة: 6:34', 2, '2026-05-04 06:16:28'),
(176, 2, 14, '2026-04-30', 'present', 'وقت البصمة: 6:47', 2, '2026-05-04 06:16:28'),
(177, 2, 15, '2026-04-30', 'present', 'وقت البصمة: 6:41', 2, '2026-05-04 06:16:28'),
(179, 2, 17, '2026-04-30', 'present', 'وقت البصمة: 6:23', 2, '2026-05-04 06:16:28'),
(180, 2, 18, '2026-04-30', 'present', 'وقت البصمة: 6:28', 2, '2026-05-04 06:16:28'),
(268, 2, 13, '2026-04-30', 'present', 'وقت البصمة: 6:33', 2, '2026-05-04 06:26:37'),
(307, 2, 16, '2026-04-30', 'present', 'وقت البصمة: 6:22', 2, '2026-05-04 08:28:39'),
(324, 2, 2, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(325, 2, 3, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(326, 2, 4, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(327, 2, 5, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(328, 2, 6, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(329, 2, 7, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(330, 2, 8, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(331, 2, 9, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(332, 2, 10, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(333, 2, 12, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(334, 2, 13, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(335, 2, 14, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(336, 2, 15, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(337, 2, 16, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(338, 2, 17, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(339, 2, 18, '2026-05-07', 'present', NULL, 2, '2026-05-07 03:54:34'),
(340, 2, 2, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(341, 2, 3, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(342, 2, 4, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(343, 2, 5, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(344, 2, 6, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(345, 2, 7, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(346, 2, 8, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(347, 2, 9, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(348, 2, 10, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(349, 2, 12, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(350, 2, 13, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(351, 2, 14, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(352, 2, 15, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(353, 2, 16, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(354, 2, 17, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42'),
(355, 2, 18, '2026-05-06', 'present', NULL, 2, '2026-05-07 03:54:42');

-- --------------------------------------------------------

--
-- بنية الجدول `daily_duty_teachers`
--

CREATE TABLE `daily_duty_teachers` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `daily_records`
--

CREATE TABLE `daily_records` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `record_date` date NOT NULL,
  `status` tinyint(1) DEFAULT NULL COMMENT '1=ملتزم, 0=غير ملتزم, NULL=لم يحدد',
  `recorded_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `daily_records`
--

INSERT INTO `daily_records` (`id`, `school_id`, `teacher_id`, `task_id`, `record_date`, `status`, `recorded_by`, `created_at`, `updated_at`) VALUES
(3, 2, 14, 6, '2026-04-26', 0, 2, '2026-04-26 20:33:45', '2026-04-26 20:33:46'),
(6, 2, 3, 6, '2026-05-03', 0, 2, '2026-05-03 04:14:43', '2026-05-03 04:14:43'),
(8, 2, 4, 6, '2026-05-03', 1, 2, '2026-05-03 04:14:45', '2026-05-03 04:14:45'),
(10, 2, 6, 6, '2026-05-03', 1, 2, '2026-05-03 04:14:49', '2026-05-03 04:14:49'),
(11, 2, 7, 6, '2026-05-03', 1, 2, '2026-05-03 04:14:51', '2026-05-03 04:14:51'),
(12, 2, 8, 6, '2026-05-03', 0, 2, '2026-05-03 04:14:55', '2026-05-03 04:15:58'),
(13, 2, 9, 6, '2026-05-03', 1, 2, '2026-05-03 04:14:58', '2026-05-03 04:14:58'),
(14, 2, 10, 6, '2026-05-03', 1, 2, '2026-05-03 04:15:01', '2026-05-03 04:15:01'),
(15, 2, 12, 6, '2026-05-03', 0, 2, '2026-05-03 04:15:08', '2026-05-03 04:15:08'),
(17, 2, 13, 6, '2026-05-03', 1, 2, '2026-05-03 04:15:11', '2026-05-03 04:15:11'),
(18, 2, 14, 6, '2026-05-03', 0, 2, '2026-05-03 04:15:14', '2026-05-03 04:15:14'),
(20, 2, 15, 6, '2026-05-03', 0, 2, '2026-05-03 04:15:16', '2026-05-03 04:15:17'),
(22, 2, 16, 6, '2026-05-03', 1, 2, '2026-05-03 04:15:18', '2026-05-03 04:15:18'),
(23, 2, 17, 6, '2026-05-03', 1, 2, '2026-05-03 04:15:20', '2026-05-03 04:15:20'),
(24, 2, 18, 6, '2026-05-03', 1, 2, '2026-05-03 04:15:22', '2026-05-03 04:15:22'),
(26, 2, 5, 9, '2026-05-03', 1, 2, '2026-05-03 08:57:32', '2026-05-03 08:57:32'),
(27, 2, 5, 10, '2026-05-03', 1, 2, '2026-05-03 08:57:40', '2026-05-03 08:57:40'),
(29, 2, 5, 6, '2026-05-03', 1, 2, '2026-05-03 08:57:52', '2026-05-03 08:57:52'),
(31, 2, 2, 6, '2026-05-03', 1, 2, '2026-05-03 09:02:14', '2026-05-03 09:02:14'),
(32, 2, 2, 6, '2026-05-04', 1, 2, '2026-05-04 05:26:59', '2026-05-04 05:26:59'),
(33, 2, 3, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:01', '2026-05-04 05:27:01'),
(34, 2, 4, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:02', '2026-05-04 05:27:02'),
(35, 2, 5, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:04', '2026-05-04 05:27:04'),
(36, 2, 6, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:06', '2026-05-04 05:27:06'),
(37, 2, 7, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:08', '2026-05-04 05:27:08'),
(39, 2, 10, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:14', '2026-05-04 05:27:14'),
(40, 2, 13, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:17', '2026-05-04 05:27:17'),
(41, 2, 15, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:20', '2026-05-04 05:27:20'),
(42, 2, 16, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:24', '2026-05-04 05:27:24'),
(43, 2, 17, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:25', '2026-05-04 05:27:25'),
(44, 2, 18, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:26', '2026-05-04 05:27:26'),
(45, 2, 8, 6, '2026-05-04', 1, 2, '2026-05-04 05:27:35', '2026-05-04 05:27:56'),
(48, 2, 9, 6, '2026-05-04', 0, 2, '2026-05-04 05:27:38', '2026-05-04 05:27:40'),
(51, 2, 12, 6, '2026-05-04', 0, 2, '2026-05-04 05:27:46', '2026-05-04 05:27:47'),
(55, 2, 14, 6, '2026-05-04', 0, 2, '2026-05-04 05:27:52', '2026-05-04 05:27:53');

-- --------------------------------------------------------

--
-- بنية الجدول `discount_codes`
--

CREATE TABLE `discount_codes` (
  `id` int(11) NOT NULL,
  `code` varchar(30) NOT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL DEFAULT 'percentage',
  `discount_value` decimal(10,2) NOT NULL COMMENT '% أو مبلغ ثابت',
  `max_uses` int(11) DEFAULT NULL COMMENT 'NULL = غير محدود',
  `used_count` int(11) DEFAULT 0,
  `valid_from` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `applicable_plans` varchar(100) DEFAULT NULL COMMENT 'مثل: basic,premium أو NULL = الكل',
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- إرجاع أو استيراد بيانات الجدول `discount_codes`
--

INSERT INTO `discount_codes` (`id`, `code`, `discount_type`, `discount_value`, `max_uses`, `used_count`, `valid_from`, `valid_until`, `applicable_plans`, `is_active`, `created_by`, `created_at`) VALUES
(1, 'AD100', 'percentage', 100.00, 5, 1, '2026-05-03', '2026-05-31', NULL, 1, 3, '2026-05-03 05:34:31');

-- --------------------------------------------------------

--
-- بنية الجدول `discount_usage`
--

CREATE TABLE `discount_usage` (
  `id` int(11) NOT NULL,
  `discount_code_id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `subscription_id` int(11) DEFAULT NULL,
  `used_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `duty_schedule`
--

CREATE TABLE `duty_schedule` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `duty_date` date NOT NULL,
  `duty_type` enum('regular','monthly') NOT NULL DEFAULT 'regular',
  `duty_month` varchar(7) DEFAULT NULL COMMENT 'YYYY-MM format for monthly duty'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `monthly_duty`
--

CREATE TABLE `monthly_duty` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `duty_month` varchar(7) NOT NULL COMMENT 'مثال: 2026-04',
  `duty_days` text DEFAULT NULL COMMENT 'JSON array of dates',
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- إرجاع أو استيراد بيانات الجدول `monthly_duty`
--

INSERT INTO `monthly_duty` (`id`, `school_id`, `teacher_id`, `duty_month`, `duty_days`, `notes`, `created_at`) VALUES
(1, 2, 5, '2026-05', '[\"2026-05-03\"]', '', '2026-05-03 08:49:13'),
(2, 2, 3, '2026-05', '[\"2026-05-04\"]', '', '2026-05-03 08:49:26'),
(3, 2, 14, '2026-05', '[\"2026-05-05\"]', '', '2026-05-03 08:49:52'),
(4, 2, 8, '2026-05', '[\"2026-05-06\"]', '', '2026-05-03 08:50:16');

-- --------------------------------------------------------

--
-- بنية الجدول `promo_codes`
--

CREATE TABLE `promo_codes` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `max_uses` int(11) NOT NULL,
  `current_uses` int(11) DEFAULT 0,
  `discount_percentage` int(11) DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `promo_codes`
--

INSERT INTO `promo_codes` (`id`, `code`, `max_uses`, `current_uses`, `discount_percentage`) VALUES
(5, 'MHAAM', 1, 1, 100);

-- --------------------------------------------------------

--
-- بنية الجدول `schools`
--

CREATE TABLE `schools` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `region` varchar(255) DEFAULT '',
  `principal_name` varchar(255) DEFAULT '',
  `vice_name` varchar(255) DEFAULT '',
  `gender` enum('male','female') DEFAULT 'male',
  `phone` varchar(20) DEFAULT '',
  `email` varchar(255) DEFAULT '',
  `logo` varchar(255) DEFAULT '',
  `plan` enum('free','basic','premium') DEFAULT 'free',
  `plan_expires_at` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `subscription_end` date DEFAULT NULL COMMENT 'تاريخ انتهاء الاشتراك',
  `subscription_plan_id` int(11) DEFAULT NULL,
  `late_minutes` int(11) DEFAULT 15 COMMENT 'دقائق التأخير إذا غاب عن الطابور',
  `break_minutes` int(11) DEFAULT 20,
  `class_minutes` int(11) DEFAULT 45,
  `duty_minutes` int(11) DEFAULT 30,
  `school_start_time` time DEFAULT '06:30:00' COMMENT 'وقت بداية الدوام',
  `taboor_end_time` time DEFAULT '06:45:00' COMMENT 'وقت انتهاء الطابور',
  `late_threshold_minutes` int(11) DEFAULT 15 COMMENT 'دقائق التأخر = الطابور',
  `work_start_time` time DEFAULT '06:45:00' COMMENT 'بداية الدوام',
  `assembly_duration` int(11) DEFAULT 15 COMMENT 'مدة الطابور بالدقائق'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `schools`
--

INSERT INTO `schools` (`id`, `name`, `region`, `principal_name`, `vice_name`, `gender`, `phone`, `email`, `logo`, `plan`, `plan_expires_at`, `is_active`, `created_at`, `updated_at`, `status`, `subscription_end`, `subscription_plan_id`, `late_minutes`, `break_minutes`, `class_minutes`, `duty_minutes`, `school_start_time`, `taboor_end_time`, `late_threshold_minutes`, `work_start_time`, `assembly_duration`) VALUES
(2, 'مسلمة بن عبدالملك', 'الادارة العامة للتعليم بمنطقة تبوك', 'صالح فريج الحويطي', 'سعد عتيق العطوي', 'male', '0502701200', 'p147799@tbkb.moe.gov.sa', '', 'premium', NULL, 1, '2026-04-26 05:27:54', '2026-05-03 05:21:46', 'active', '2026-12-31', NULL, 15, 20, 45, 30, '06:30:00', '06:45:00', 15, '06:45:00', 15),
(3, 'حساب الادمن', '', 'صالح فريج الحويطي', '', 'male', '', '', '', 'free', NULL, 1, '2026-04-26 15:36:43', '2026-04-26 15:36:43', 'active', NULL, NULL, 15, 20, 45, 30, '06:30:00', '06:45:00', 15, '06:45:00', 15),
(4, 'ت', 'ت', 'ت', '', 'male', '', '', '', 'basic', NULL, 1, '2026-05-03 05:49:10', '2026-05-03 05:49:10', 'active', '2027-05-03', NULL, 15, 20, 45, 30, '06:30:00', '06:45:00', 15, '06:45:00', 15),
(5, '‏i', '‏o', '‏o', '', 'male', '', '', '', 'premium', NULL, 1, '2026-05-03 05:58:01', '2026-05-03 05:58:01', 'active', NULL, NULL, 15, 20, 45, 30, '06:30:00', '06:45:00', 15, '06:45:00', 15),
(6, 'مجمع الامام الشاطبي لتحفيظ القرآن الكريم', 'تبوك', 'حمدان أحمد الشهري', '', 'male', '', '', '', 'free', NULL, 1, '2026-05-07 04:07:13', '2026-05-07 04:07:13', 'active', NULL, NULL, 15, 20, 45, 30, '06:30:00', '06:45:00', 15, '06:45:00', 15);

-- --------------------------------------------------------

--
-- بنية الجدول `schools_data`
--

CREATE TABLE `schools_data` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `school_info` longtext DEFAULT NULL,
  `subscription_end` date DEFAULT NULL,
  `used_promo_code` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `schools_data`
--

INSERT INTO `schools_data` (`id`, `username`, `password`, `school_info`, `subscription_end`, `used_promo_code`) VALUES
(3, '177270', '123456', '{\"school\":{\"schoolName\":\"مسلمة بن عبدالملك\",\"region\":\"الإدارة العامة للتعليم\",\"principal\":\"المدير\",\"vice\":\"الوكيل\",\"gender\":\"male\"},\"teachers\":[],\"records\":[],\"schedules\":[],\"att\":[]}', '2027-04-24', 'MHAAM'),
(4, 'Aaammm', '123456', '{\"school\":{\"schoolName\":\"Yuuoujk\",\"region\":\"الإدارة العامة للتعليم\",\"principal\":\"المدير\",\"vice\":\"الوكيل\",\"gender\":\"male\"},\"teachers\":[],\"records\":[],\"schedules\":[],\"att\":[]}', '2027-04-24', 'بدون كود');

-- --------------------------------------------------------

--
-- بنية الجدول `school_subscriptions`
--

CREATE TABLE `school_subscriptions` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `amount_paid` decimal(10,2) DEFAULT 0.00,
  `discount_code` varchar(30) DEFAULT NULL,
  `discount_amount` decimal(10,2) DEFAULT 0.00,
  `status` enum('active','expired','cancelled') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- إرجاع أو استيراد بيانات الجدول `school_subscriptions`
--

INSERT INTO `school_subscriptions` (`id`, `school_id`, `plan_id`, `start_date`, `end_date`, `amount_paid`, `discount_code`, `discount_amount`, `status`, `created_at`) VALUES
(1, 4, 2, '2026-05-03', '2027-05-03', 29.00, NULL, 0.00, 'active', '2026-05-03 05:49:11');

-- --------------------------------------------------------

--
-- بنية الجدول `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` int(11) NOT NULL,
  `plan_key` varchar(30) NOT NULL COMMENT 'free, basic, premium',
  `plan_name` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'SAR شهري',
  `duration_months` int(11) NOT NULL DEFAULT 1,
  `max_teachers` int(11) DEFAULT NULL COMMENT 'NULL = غير محدود',
  `features` text DEFAULT NULL COMMENT 'JSON للميزات',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- إرجاع أو استيراد بيانات الجدول `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `plan_key`, `plan_name`, `price`, `duration_months`, `max_teachers`, `features`, `is_active`, `created_at`) VALUES
(2, 'basic', 'أساسي', 29.00, 12, 20, '{\"tasks\":true,\"reports\":true,\"export\":false}', 1, '2026-04-26 05:28:59'),
(3, 'premium', 'مميز', 49.00, 12, NULL, '{\"tasks\":true,\"reports\":true,\"export\":true}', 1, '2026-04-26 05:28:59'),
(7, 'free', 'مجاني', 0.00, 1, 10, '{\"tasks\":true,\"reports\":false,\"export\":false}', 1, '2026-04-26 15:28:42');

-- --------------------------------------------------------

--
-- بنية الجدول `supervision_schedule`
--

CREATE TABLE `supervision_schedule` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `day_of_week` tinyint(4) NOT NULL COMMENT '0=أحد, 1=إثنين, 2=ثلاثاء, 3=أربعاء, 4=خميس'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `supervision_schedule`
--

INSERT INTO `supervision_schedule` (`id`, `school_id`, `teacher_id`, `day_of_week`) VALUES
(10, 2, 2, 0),
(11, 2, 3, 0),
(12, 2, 5, 1),
(13, 2, 6, 2),
(14, 2, 7, 4),
(15, 2, 8, 3),
(16, 2, 13, 4),
(17, 2, 14, 3),
(18, 2, 15, 2),
(19, 2, 16, 1);

-- --------------------------------------------------------

--
-- بنية الجدول `system_settings`
--

CREATE TABLE `system_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `system_settings`
--

INSERT INTO `system_settings` (`setting_key`, `setting_value`) VALUES
('semester_end', '2026-05-31');

-- --------------------------------------------------------

--
-- بنية الجدول `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `task_key` varchar(50) NOT NULL,
  `task_label` varchar(100) NOT NULL,
  `task_type` enum('daily','weekly','monthly') DEFAULT 'daily',
  `sort_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `tasks`
--

INSERT INTO `tasks` (`id`, `school_id`, `task_key`, `task_label`, `task_type`, `sort_order`, `is_active`) VALUES
(6, 2, 'morning', 'الطابور الصباحي', 'daily', 1, 1),
(7, 2, 'waiting', 'الانتظار', 'daily', 2, 1),
(8, 2, 'supervision', 'الإشراف', 'weekly', 3, 1),
(9, 2, 'duty', 'المناوبة', 'monthly', 4, 1),
(10, 2, 'madrasati', 'منصة مدرستي', 'daily', 5, 1),
(11, 3, 'morning', 'الطابور الصباحي', 'daily', 1, 1),
(12, 3, 'waiting', 'الانتظار', 'daily', 2, 1),
(13, 3, 'supervision', 'الإشراف', 'weekly', 3, 1),
(14, 3, 'duty', 'المناوبة', 'monthly', 4, 1),
(15, 3, 'madrasati', 'منصة مدرستي', 'daily', 5, 1),
(16, 4, 'morning', 'الطابور الصباحي', 'daily', 1, 1),
(17, 4, 'waiting', 'الانتظار', 'daily', 2, 1),
(18, 4, 'supervision', 'الإشراف', 'weekly', 3, 1),
(19, 4, 'duty', 'المناوبة', 'monthly', 4, 1),
(20, 4, 'madrasati', 'منصة مدرستي', 'daily', 5, 1),
(21, 5, 'morning', 'الطابور الصباحي', 'daily', 1, 1),
(22, 5, 'waiting', 'الانتظار', 'daily', 2, 1),
(23, 5, 'supervision', 'الإشراف', 'weekly', 3, 1),
(24, 5, 'duty', 'المناوبة', 'monthly', 4, 1),
(25, 5, 'madrasati', 'منصة مدرستي', 'daily', 5, 1),
(26, 6, 'morning', 'الطابور الصباحي', 'daily', 1, 1),
(27, 6, 'waiting', 'الانتظار', 'daily', 2, 1),
(28, 6, 'supervision', 'الإشراف', 'weekly', 3, 1),
(29, 6, 'duty', 'المناوبة', 'monthly', 4, 1),
(30, 6, 'madrasati', 'منصة مدرستي', 'daily', 5, 1);

-- --------------------------------------------------------

--
-- بنية الجدول `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `national_id` varchar(20) DEFAULT '',
  `job_number` varchar(20) DEFAULT '',
  `specialty` varchar(100) DEFAULT '',
  `phone` varchar(20) DEFAULT '',
  `email` varchar(255) DEFAULT '',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `teachers`
--

INSERT INTO `teachers` (`id`, `school_id`, `name`, `national_id`, `job_number`, `specialty`, `phone`, `email`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 2, 'خالد علي سليم العطوي', '1029049077', '', '', '0557834548', 't383188@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(3, 2, 'اسامه عبدالرحمن عتيق العتيق', '1000909893', '', '', '0507706420', 't9508617@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(4, 2, 'صالح شرفاني عقيل العبدلي', '1087824932', '', '', '0550631588', 't398594@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(5, 2, 'عبدالله بن محمد علي سلامي', '1007816380', '', '', '0503570067', 't602603@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(6, 2, 'فهد بن محمد بن سالم شامان', '1004955835', '', '', '0507613253', 't605519@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(7, 2, 'عمر فالح علي البلوي', '1008257493', '', '', '0505380573', 't783473@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(8, 2, 'محمد مسلم سلامة البلوي', '1033294883', '', '', '0531053182', 't244429@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(9, 2, 'سلمان عودة سليم البلوي', '1052009527', '', '', '0550056685', 't238841@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(10, 2, 'عبدالهادي عمر غصاب العنزي', '1066602036', '', '', '0598844446', 't159511@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(11, 2, 'يزيد ابراهيم علي العمري', '1055724775', '', '', '0567631113', 't9120664@tbkb.moe.gov.sa', 0, '2026-04-26 15:29:08', '2026-05-03 08:09:44'),
(12, 2, 'أحمد بن موسى بن عبدالرحمن نوح', '1005528789', '', '', '0540508989', 'ahmed3315@hotmail.com', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(13, 2, 'سهل عبدالله محمد البلوي', '1009900174', '', '', '0555372988', 't813451@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(14, 2, 'سلطان صالح سعود الشمري', '1072477043', '', '', '0503576747', 't538148@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(15, 2, 'سليمان حمد سالم العطوي', '1010882239', '', '', '0540555403', 't219405@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(16, 2, 'محمد بن عياد بن عيد البلوي', '1003097340', '', '', '0564711670', 't773677@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(17, 2, 'طارق حسن شوعي حكمي', '1078709720', '', '', '0569388090', 't675997@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08'),
(18, 2, 'احمد ظافر على الشهري', '1007131442', '', '', '0505379210', 't840152@tbkb.moe.gov.sa', 1, '2026-04-26 15:29:08', '2026-04-26 15:29:08');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `school_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','teacher','superadmin') NOT NULL DEFAULT 'teacher',
  `phone` varchar(20) DEFAULT '',
  `is_active` tinyint(1) DEFAULT 1,
  `last_login` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `school_id`, `name`, `email`, `password`, `role`, `phone`, `is_active`, `last_login`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 2, 'صالح', 'p147799@tbkb.moe.gov.sa', '$2y$12$4qNbUOOJYN9PnGPX8TpbYO9OXJG7RDV8ShPdMJYccIeAmShmnVFDu', 'admin', '', 1, '2026-05-04 07:12:49', NULL, '2026-04-26 05:27:54', '2026-05-04 07:12:49'),
(3, 3, 'saleh1200f@gmail.com', 'saleh1200f@gmail.com', '$2y$12$C5lf1eofTf.IWcmgbqlc2.MfVLwhzSu/Wu8EPPiR3U5jLVo9O.sgG', 'superadmin', '', 1, '2026-05-03 19:37:27', NULL, '2026-04-26 15:36:44', '2026-05-03 19:37:27'),
(4, 4, 'ت', 'admin@mhaam.online', '$2y$12$hn.00G1FskoOTy/X7GAaJ.GWT88U9vg48glzMrCX/fDhraxkVskLS', 'admin', '', 1, NULL, NULL, '2026-05-03 05:49:11', '2026-05-03 05:49:11'),
(5, 5, '‏o', 'hghhh@mhaam.online', '$2y$12$M.r6xXbtdCv4dUAxYQFGnuaORPfDxWHCjiVWK.SXog01SULLw2bGi', 'admin', '', 1, NULL, NULL, '2026-05-03 05:58:01', '2026-05-03 05:58:01'),
(6, 6, 'حمدان أحمد الشهري', 'saudaziz67@gmail.com', '$2y$12$/QkUC.LVHqfk5a.qnhVri.jOqZJ9c.WGVLzWcE2fHH3g1u/qWMTbO', 'admin', '', 1, '2026-05-07 04:07:43', NULL, '2026-05-07 04:07:13', '2026-05-07 04:07:43');

--
-- Indexes for dumped tables
--

--
-- فهارس للجدول `accountability_records`
--
ALTER TABLE `accountability_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_school` (`school_id`),
  ADD KEY `idx_teacher` (`teacher_id`),
  ADD KEY `idx_teacher_type` (`school_id`,`teacher_id`,`acc_type`),
  ADD KEY `idx_form_type` (`form_type`);

--
-- فهارس للجدول `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_school` (`school_id`),
  ADD KEY `idx_date` (`created_at`);

--
-- فهارس للجدول `daily_attendance`
--
ALTER TABLE `daily_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_attendance` (`school_id`,`teacher_id`,`record_date`),
  ADD KEY `teacher_id` (`teacher_id`),
  ADD KEY `idx_date` (`record_date`),
  ADD KEY `idx_school_date` (`school_id`,`record_date`),
  ADD KEY `idx_att_date` (`school_id`,`record_date`);

--
-- فهارس للجدول `daily_duty_teachers`
--
ALTER TABLE `daily_duty_teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_daily_duty` (`school_id`,`teacher_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- فهارس للجدول `daily_records`
--
ALTER TABLE `daily_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_record` (`school_id`,`teacher_id`,`task_id`,`record_date`),
  ADD KEY `teacher_id` (`teacher_id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `idx_school_date` (`school_id`,`record_date`);

--
-- فهارس للجدول `discount_codes`
--
ALTER TABLE `discount_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_code` (`code`);

--
-- فهارس للجدول `discount_usage`
--
ALTER TABLE `discount_usage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `discount_code_id` (`discount_code_id`),
  ADD KEY `school_id` (`school_id`);

--
-- فهارس للجدول `duty_schedule`
--
ALTER TABLE `duty_schedule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_duty` (`school_id`,`duty_date`,`duty_type`),
  ADD KEY `teacher_id` (`teacher_id`),
  ADD KEY `idx_school_date` (`school_id`,`duty_date`);

--
-- فهارس للجدول `monthly_duty`
--
ALTER TABLE `monthly_duty`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_month_teacher` (`school_id`,`teacher_id`,`duty_month`),
  ADD KEY `idx_month` (`school_id`,`duty_month`);

--
-- فهارس للجدول `promo_codes`
--
ALTER TABLE `promo_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- فهارس للجدول `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`);

--
-- فهارس للجدول `schools_data`
--
ALTER TABLE `schools_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- فهارس للجدول `school_subscriptions`
--
ALTER TABLE `school_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_school` (`school_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `plan_id` (`plan_id`);

--
-- فهارس للجدول `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plan_key` (`plan_key`);

--
-- فهارس للجدول `supervision_schedule`
--
ALTER TABLE `supervision_schedule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_supervision` (`school_id`,`teacher_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- فهارس للجدول `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- فهارس للجدول `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_school` (`school_id`);

--
-- فهارس للجدول `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_school` (`school_id`);

--
-- فهارس للجدول `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_school` (`school_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accountability_records`
--
ALTER TABLE `accountability_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `daily_attendance`
--
ALTER TABLE `daily_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=356;

--
-- AUTO_INCREMENT for table `daily_duty_teachers`
--
ALTER TABLE `daily_duty_teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_records`
--
ALTER TABLE `daily_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `discount_codes`
--
ALTER TABLE `discount_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `discount_usage`
--
ALTER TABLE `discount_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `duty_schedule`
--
ALTER TABLE `duty_schedule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `monthly_duty`
--
ALTER TABLE `monthly_duty`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `promo_codes`
--
ALTER TABLE `promo_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `schools_data`
--
ALTER TABLE `schools_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `school_subscriptions`
--
ALTER TABLE `school_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `supervision_schedule`
--
ALTER TABLE `supervision_schedule`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- القيود المفروضة على الجداول الملقاة
--

--
-- قيود الجداول `accountability_records`
--
ALTER TABLE `accountability_records`
  ADD CONSTRAINT `accountability_records_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `accountability_records_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `daily_attendance`
--
ALTER TABLE `daily_attendance`
  ADD CONSTRAINT `daily_attendance_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_attendance_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `daily_duty_teachers`
--
ALTER TABLE `daily_duty_teachers`
  ADD CONSTRAINT `daily_duty_teachers_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_duty_teachers_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `daily_records`
--
ALTER TABLE `daily_records`
  ADD CONSTRAINT `daily_records_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_records_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_records_ibfk_3` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `discount_usage`
--
ALTER TABLE `discount_usage`
  ADD CONSTRAINT `discount_usage_ibfk_1` FOREIGN KEY (`discount_code_id`) REFERENCES `discount_codes` (`id`),
  ADD CONSTRAINT `discount_usage_ibfk_2` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `duty_schedule`
--
ALTER TABLE `duty_schedule`
  ADD CONSTRAINT `duty_schedule_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `duty_schedule_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `school_subscriptions`
--
ALTER TABLE `school_subscriptions`
  ADD CONSTRAINT `school_subscriptions_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `school_subscriptions_ibfk_2` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`);

--
-- قيود الجداول `supervision_schedule`
--
ALTER TABLE `supervision_schedule`
  ADD CONSTRAINT `supervision_schedule_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `supervision_schedule_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `teachers`
--
ALTER TABLE `teachers`
  ADD CONSTRAINT `teachers_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`school_id`) REFERENCES `schools` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
