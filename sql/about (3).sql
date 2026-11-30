-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 30, 2026 lúc 04:52 PM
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
-- Cấu trúc bảng cho bảng `about`
--

CREATE TABLE `about` (
  `member_id` int(11) NOT NULL,
  `student_id` varchar(15) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `part1_role` varchar(100) NOT NULL,
  `part1_work` text NOT NULL,
  `part2_role` varchar(100) NOT NULL,
  `part2_work` text NOT NULL,
  `quote` text NOT NULL,
  `quote_vi` text DEFAULT NULL,
  `dream_role` varchar(255) DEFAULT NULL,
  `coding_snack` varchar(255) DEFAULT NULL,
  `hometown` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `about`
--

INSERT INTO `about` (`member_id`, `student_id`, `full_name`, `part1_role`, `part1_work`, `part2_role`, `part2_work`, `quote`, `quote_vi`, `dream_role`, `coding_snack`, `hometown`) VALUES
(1, '106217835', 'Anh Vu Pham', 'Backend Developer', 'Implemented database connectivity, settings.php, and security guards.', 'Team Lead', 'Coordinated project architecture and sprint tracking on Jira.', 'This website is powered by coffee and existential dread.', 'Trang web này được vận hành bằng cà phê và sự khủng hoảng hiện sinh.', 'Master Layout & System Architecture (index.html)', 'Vietnamese Black Coffee(Cà Phê Đen)', 'Dong Thap, Vietnam'),
(4, '10691366', 'Nguyen Cao Minh Tat', 'Team Visuals & Jira Scrum Master', 'Developed about.html with nested lists, a team portrait under 300KB, and a table with hover effects.', 'Dynamic about & Contribution DB', 'Seed the about table with member information and load member profile dynamically into about.php', 'Do not compare the first chapter of your life to the tenth chapter of someone else.', 'Đừng dùng chương đầu tiên của cuộc đời mình để so sánh với chương thứ mười của người khác.', 'Team Visuals & Jira Scrum Master (about.html)', 'Masala Chai & Roasted Pistachios', 'Can Tho, Vietnam'),
(5, '106638368', 'Ho Kim Hoan Nguyen', 'Information Architecture & Semantic Expert', 'Developed jobs.html using semantic HTML5, headings, ordered and unordered lists, sections, and a right-aligned aside box. Reviewed HTML and CSS syntax', 'Dynamic Job Catalog Rendering', 'Assigned NEX-203: Load job information from MySQL into jobs.php, display job cards dynamically, and preserve the existing page layout', 'Bad days build better days.', 'Những ngày giông bão tạo nên ngày tháng tươi đẹp hơn.', 'Information Architecture & Semantic Expert (jobs.html)', 'Sting & play Minecraft', 'Can Tho, Vietnam'),
(6, '106913272', 'Anh Quan Nguyen', 'Form Logic & Accessibility Lead', 'Developed apply.html using Flexbox, HTML5 form validation, required fields, fieldsets, legends, input labels, and keyboard accessibility', 'EOI Processing & Server-Side Validation', 'Assigned NEX-201 and NEX-202: Create the eoi table when needed, block direct GET access to process_eoi.php, validate submitted form data, and save valid applications', 'You can cry, can swear, can do whatever you want if you fail. But if you give up, you are a failure.', 'Bạn có thể khóc, có thể chửi, có thể làm bất cứ thứ gì nếu thất bại. Nhưng nếu từ bỏ, thì bạn không khác gì một kẻ thất bại.', 'Form Logic & Accesibility Lead (apply.html)', 'Vietnamese Black Coffee(Cà Phê Đen)', 'Dong Thap, Vietnam');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `about`
--
ALTER TABLE `about`
  ADD PRIMARY KEY (`member_id`),
  ADD UNIQUE KEY `up_about_student_id` (`student_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `about`
--
ALTER TABLE `about`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
