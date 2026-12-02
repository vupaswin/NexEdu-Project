-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 02, 2026 lúc 01:07 PM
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
  `quote` text NOT NULL,
  `quote_vi` text DEFAULT NULL,
  `dream_role` varchar(255) DEFAULT NULL,
  `coding_snack` varchar(255) DEFAULT NULL,
  `hometown` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `about`
--

INSERT INTO `about` (`member_id`, `student_id`, `full_name`, `quote`, `quote_vi`, `dream_role`, `coding_snack`, `hometown`) VALUES
(1, '106217835', 'Anh Vu Pham', 'This website is powered by coffee and existential dread.', 'Trang web này được vận hành bằng cà phê và sự khủng hoảng hiện sinh.', 'Master Layout & System Architecture (index.html)', 'Vietnamese Black Coffee(Cà Phê Đen)', 'Dong Thap, Vietnam'),
(4, '10691366', 'Nguyen Cao Minh Tat', 'Do not compare the first chapter of your life to the tenth chapter of someone else.', 'Đừng dùng chương đầu tiên của cuộc đời mình để so sánh với chương thứ mười của người khác.', 'Team Visuals & Jira Scrum Master (about.html)', 'Masala Chai & Roasted Pistachios', 'Can Tho, Vietnam'),
(5, '106638368', 'Ho Kim Hoan Nguyen', 'Bad days build better days.', 'Những ngày giông bão tạo nên ngày tháng tươi đẹp hơn.', 'Information Architecture & Semantic Expert (jobs.html)', 'Sting & play Minecraft', 'Can Tho, Vietnam'),
(6, '106913272', 'Anh Quan Nguyen', 'You can cry, can swear, can do whatever you want if you fail. But if you give up, you are a failure.', 'Bạn có thể khóc, có thể chửi, có thể làm bất cứ thứ gì nếu thất bại. Nhưng nếu từ bỏ, thì bạn không khác gì một kẻ thất bại.', 'Form Logic & Accesibility Lead (apply.html)', 'Vietnamese Black Coffee(Cà Phê Đen)', 'Dong Thap, Vietnam');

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
