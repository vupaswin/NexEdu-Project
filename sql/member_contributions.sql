-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 30, 2026 lúc 04:53 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `nexedu-db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `member_contributions`
--

CREATE TABLE `member_contributions` (
  `contribution_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `project_part` varchar(20) NOT NULL,
  `role` varchar(100) NOT NULL,
  `work_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `member_contributions`
--

INSERT INTO `member_contributions` (`contribution_id`, `member_id`, `project_part`, `role`, `work_description`) VALUES
(1, 1, 'Part 1', 'Backend Developer', 'Implemented database connectivity, settings.php, and security guards.'),
(2, 4, 'Part 1', 'Team Visuals & Jira Scrum Master', 'Developed about.html with nested lists, a team portrait under 300KB, and a table with hover effects.'),
(3, 5, 'Part 1', 'Information Architecture & Semantic Expert', 'Developed jobs.html using semantic HTML5, headings, ordered and unordered lists, sections, and a right-aligned aside box. Reviewed HTML and CSS syntax'),
(4, 6, 'Part 1', 'Form Logic & Accessibility Lead', 'Developed apply.html using Flexbox, HTML5 form validation, required fields, fieldsets, legends, input labels, and keyboard accessibility'),
(8, 1, 'Part 2', 'Team Lead', 'Coordinated project architecture and sprint tracking on Jira.'),
(9, 4, 'Part 2', 'Dynamic about & Contribution DB', 'Seed the about table with member information and load member profile dynamically into about.php'),
(10, 5, 'Part 2', 'Dynamic Job Catalog Rendering', 'Assigned NEX-203: Load job information from MySQL into jobs.php, display job cards dynamically, and preserve the existing page layout'),
(11, 6, 'Part 2', 'EOI Processing & Server-Side Validation', 'Assigned NEX-201 and NEX-202: Create the eoi table when needed, block direct GET access to process_eoi.php, validate submitted form data, and save valid applications');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `member_contributions`
--
ALTER TABLE `member_contributions`
  ADD PRIMARY KEY (`contribution_id`),
  ADD UNIQUE KEY `uq_member_project_part` (`member_id`,`project_part`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `member_contributions`
--
ALTER TABLE `member_contributions`
  MODIFY `contribution_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `member_contributions`
--
ALTER TABLE `member_contributions`
  ADD CONSTRAINT `member_contributions_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `about` (`member_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
