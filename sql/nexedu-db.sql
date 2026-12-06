-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2026 at 10:16 AM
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
-- Database: `nexedu-db`
--

-- --------------------------------------------------------

--
-- Table structure for table `about`
--

CREATE TABLE `about` (
  `member_id` int(11) NOT NULL,
  `student_id` varchar(15) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `dream_role` varchar(255) DEFAULT NULL,
  `coding_snack` varchar(255) DEFAULT NULL,
  `hometown` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about`
--

INSERT INTO `about` (`member_id`, `student_id`, `full_name`, `dream_role`, `coding_snack`, `hometown`) VALUES
(1, '106217835', 'Anh Vu Pham', 'Master Layout & System Architecture (index.html)', 'Vietnamese Black Coffee(Cà Phê Đen)', 'Dong Thap, Vietnam'),
(4, '106913366', 'Nguyen Cao Minh Tat', 'Team Visuals & Jira Scrum Master (about.html)', 'Masala Chai & Roasted Pistachios', 'Can Tho, Vietnam'),
(5, '106638368', 'Ho Kim Hoan Nguyen', 'Information Architecture & Semantic Expert (jobs.html)', 'Sting & play Minecraft', 'Can Tho, Vietnam'),
(6, '106913272', 'Anh Quan Nguyen', 'Form Logic & Accessibility Lead (apply.html)', 'Vietnamese Black Coffee(Cà Phê Đen)', 'Dong Thap, Vietnam');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `reports_to` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `reports_to`) VALUES
(1, 'Engineering • Cloud Platform', 'Principal Cloud Architect'),
(2, 'Design & Product', 'Design Team Lead'),
(3, 'AI & Data Science', 'Lead AI Architect');

-- --------------------------------------------------------

--
-- Table structure for table `eoi`
--

CREATE TABLE `eoi` (
  `EOInumber` int(11) NOT NULL,
  `job_ref` varchar(5) NOT NULL,
  `first_name` varchar(20) NOT NULL,
  `last_name` varchar(20) NOT NULL,
  `dob` date NOT NULL,
  `gender` varchar(20) NOT NULL,
  `address` varchar(40) NOT NULL,
  `suburb` varchar(40) NOT NULL,
  `state` varchar(3) NOT NULL,
  `postcode` varchar(4) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `other_skills` text DEFAULT NULL,
  `status` enum('New','Current','Final') DEFAULT 'New',
  `eoi_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `eoi`
--

INSERT INTO `eoi` (`EOInumber`, `job_ref`, `first_name`, `last_name`, `dob`, `gender`, `address`, `suburb`, `state`, `postcode`, `email`, `phone`, `other_skills`, `status`, `eoi_date`) VALUES
(1, 'ED101', 'John', 'Doe', '2000-05-15', 'Male', '123 Nguyen Van Cu', 'Ninh Kieu', 'CT', '9000', 'john.doe@example.com', '0912345678', 'Quick learner and team player.', 'New', '2026-11-08 09:01:54'),
(2, 'UX204', 'Jane', 'Smith', '1998-11-20', 'Female', '456 Le Loi', 'Binh Thuy', 'CT', '9001', 'jane.smith@example.com', '0987654321', 'Certified graphic designer.', 'Current', '2026-11-08 09:01:54'),
(3, 'UX204', 'Alex', 'Johnson', '1995-03-10', 'Other', '789 Tran Hung Dao', 'Cai Rang', 'CT', '9002', 'alex.j@example.com', '0901122334', 'Experienced in server troubleshooting.', 'Final', '2026-11-08 09:01:54');

-- --------------------------------------------------------

--
-- Table structure for table `eoi_skills`
--

CREATE TABLE `eoi_skills` (
  `EOInumber` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `eoi_skills`
--

INSERT INTO `eoi_skills` (`EOInumber`, `skill_id`) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 1),
(3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `job_ref` varchar(5) NOT NULL,
  `job_title` varchar(100) NOT NULL,
  `department_id` int(11) NOT NULL,
  `location` varchar(50) NOT NULL,
  `salary` varchar(100) NOT NULL,
  `overview` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`job_ref`, `job_title`, `department_id`, `location`, `salary`, `overview`) VALUES
('ED101', 'Senior Learning Platform Engineer', 1, 'Can Tho Campus / Hybrid', '35,000,000 - 45,000,000 VND/month', 'As a Senior Learning Platform Engineer, you will build and maintain core services for our learning system, ensuring high performance and reliability for students and teachers.'),
('ML305', 'Machine Learning Engineer (Adaptive Learning)', 3, 'Ho Chi Minh City / Remote', '32,000,000 - 42,000,000 VND/month', 'Design and deploy AI recommendation and adaptive assessment models to personalize learning paths across NexEdu platforms.'),
('UX204', 'Accessibility UX Designer', 2, 'Can Tho / Ho Chi Minh City', '22,000,000 - 30,000,000 VND/month', 'We are looking for a UX Designer to help us build user-friendly and accessible interfaces for everyone, including users with disabilities.');

-- --------------------------------------------------------

--
-- Table structure for table `job_requirements`
--

CREATE TABLE `job_requirements` (
  `req_id` int(11) NOT NULL,
  `job_ref` varchar(5) NOT NULL,
  `req_type` enum('responsibility','essential','preferable') NOT NULL,
  `sort_order` int(11) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_requirements`
--

INSERT INTO `job_requirements` (`req_id`, `job_ref`, `req_type`, `sort_order`, `description`) VALUES
(1, 'ED101', 'responsibility', 1, 'Architect and maintain scalable RESTful APIs and backend microservices supporting real-time classroom delivery.'),
(2, 'ED101', 'responsibility', 2, 'Optimize relational database schemas, indexing strategies, and high-concurrency queries for student analytics.'),
(3, 'ED101', 'responsibility', 3, 'Implement automated CI/CD pipelines, container orchestration, and observability monitoring across cloud environments.'),
(4, 'ED101', 'responsibility', 4, 'Collaborate with accessibility engineers to ensure server-rendered endpoints meet WCAG 2.1 AA compliance.'),
(5, 'ED101', 'essential', 1, 'Bachelor\'s degree in Computer Science, Software Engineering, or equivalent practical experience.'),
(6, 'ED101', 'essential', 2, '3+ years of production experience building backend services in PHP, Python, or Node.js with relational databases (MySQL/PostgreSQL).'),
(7, 'ED101', 'essential', 3, 'Strong understanding of web security fundamentals (OWASP Top 10, prepared statements, authentication flows).'),
(8, 'ED101', 'preferable', 1, 'Experience deploying workloads on AWS or GCP using Docker and Infrastructure-as-Code tools.'),
(9, 'ED101', 'preferable', 2, 'Background in EdTech platforms or high-availability student assessment systems.'),
(10, 'UX204', 'responsibility', 1, 'Design inclusive, WCAG 2.1 AA/AAA compliant user flows, wireframes, and interactive prototypes for web and mobile learners.'),
(11, 'UX204', 'responsibility', 2, 'Conduct usability testing sessions with diverse student cohorts, including learners using screen readers and keyboard navigation.'),
(12, 'UX204', 'responsibility', 3, 'Maintain and evolve the NexEdu semantic design system, color contrast tokens, and component documentation.'),
(13, 'UX204', 'responsibility', 4, 'Partner closely with frontend developers during implementation to verify semantic HTML structure and ARIA landmarks.'),
(14, 'UX204', 'essential', 1, 'Portfolio demonstrating end-to-end UX/UI product design with a strong focus on accessibility and responsive web interfaces.'),
(15, 'UX204', 'essential', 2, 'Proficiency in Figma and working knowledge of semantic HTML5, CSS3, and assistive technologies (NVDA, VoiceOver).'),
(16, 'UX204', 'essential', 3, '2+ years of experience designing user-centered digital products in agile cross-functional teams.'),
(17, 'UX204', 'preferable', 1, 'Certification in web accessibility (IAAP CPACC or WAS) or formal training in inclusive design.'),
(18, 'UX204', 'preferable', 2, 'Experience designing bilingual (Vietnamese/English) educational or enterprise interfaces.'),
(19, 'ML305', 'responsibility', 1, 'Develop predictive models to identify at-risk students early and recommend personalized learning pathways.'),
(20, 'ML305', 'responsibility', 2, 'Build reproducible ETL data pipelines and feature stores from anonymized LMS engagement logs.'),
(21, 'ML305', 'responsibility', 3, 'Evaluate model fairness, calibration, and precision/recall trade-offs across imbalanced educational datasets.'),
(22, 'ML305', 'responsibility', 4, 'Deploy low-latency inference endpoints and integrate analytics dashboards for academic advisors.'),
(23, 'ML305', 'essential', 1, 'Degree in Computer Science, Artificial Intelligence, Data Science, or a related quantitative discipline.'),
(24, 'ML305', 'essential', 2, 'Strong proficiency in Python, SQL, and machine learning frameworks (scikit-learn, PyTorch, or TensorFlow).'),
(25, 'ML305', 'essential', 3, 'Solid foundation in statistical evaluation, class-imbalance handling, and data preprocessing.'),
(26, 'ML305', 'preferable', 1, 'Experience with workflow orchestration tools (KNIME, Airflow) or MLOps model monitoring.'),
(27, 'ML305', 'preferable', 2, 'Familiarity with explainable AI (SHAP/LIME) and privacy-preserving educational data mining.');

-- --------------------------------------------------------

--
-- Table structure for table `member_contributions`
--

CREATE TABLE `member_contributions` (
  `contribution_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `project_part` varchar(20) NOT NULL,
  `role` varchar(100) NOT NULL,
  `work_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member_contributions`
--

INSERT INTO `member_contributions` (`contribution_id`, `member_id`, `project_part`, `role`, `work_description`) VALUES
(1, 1, 'Part 1', 'Master Layout & System Architecture', 'Designed index.html, unified styles.css layout system, responsive typography, and department allocation tables.'),
(2, 4, 'Part 1', 'Team Visuals & Jira Scrum Master', 'Developed about.html with nested lists, a team portrait under 300KB, and a table with hover effects.'),
(3, 5, 'Part 1', 'Information Architecture & Semantic Expert', 'Developed jobs.html using semantic HTML5, headings, ordered and unordered lists, sections, and a right-aligned aside box. Reviewed HTML and CSS syntax'),
(4, 6, 'Part 1', 'Form Logic & Accessibility Lead', 'Developed apply.html using Flexbox, HTML5 form validation, required fields, fieldsets, legends, input labels, and keyboard accessibility'),
(8, 1, 'Part 2', 'Team Lead & HR Security Architect', 'Built shared modules/*.inc, settings.php, users table, login/logout.php, manage.php (CRUD, sorting, confirmation pop-up), and final QA.'),
(9, 4, 'Part 2', 'Dynamic about & Contribution DB', 'Seed the about table with member information and load member profile dynamically into about.php'),
(10, 5, 'Part 2', 'Dynamic Job Catalog Rendering', 'Assigned NEX-203: Load job information from MySQL into jobs.php, display job cards dynamically, and preserve the existing page layout'),
(11, 6, 'Part 2', 'EOI Processing & Server-Side Validation', 'Assigned NEX-201 and NEX-202: Create the eoi table when needed, block direct GET access to process_eoi.php, validate submitted form data, and save valid applications');

-- --------------------------------------------------------

--
-- Table structure for table `member_quotes`
--

CREATE TABLE `member_quotes` (
  `quote_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `language_code` varchar(10) NOT NULL,
  `quote_text` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `member_quotes`
--

INSERT INTO `member_quotes` (`quote_id`, `member_id`, `language_code`, `quote_text`) VALUES
(1, 1, 'en', 'This website is powered by coffee and existential dread.'),
(2, 4, 'en', 'Do not compare the first chapter of your life to the tenth chapter of someone else.'),
(3, 5, 'en', 'Bad days build better days.'),
(4, 6, 'en', 'You can cry, can swear, can do whatever you want if you fail. But if you give up, you are a failure.'),
(8, 1, 'vi', 'Trang web này được vận hành bằng cà phê và sự khủng hoảng hiện sinh.'),
(9, 4, 'vi', 'Đừng dùng chương đầu tiên của cuộc đời mình để so sánh với chương thứ mười của người khác.'),
(10, 5, 'vi', 'Những ngày giông bão tạo nên ngày tháng tươi đẹp hơn.'),
(11, 6, 'vi', 'Bạn có thể khóc, có thể chửi, có thể làm bất cứ thứ gì nếu thất bại. Nhưng nếu từ bỏ, thì bạn không khác gì một kẻ thất bại.');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `skill_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`skill_id`, `skill_name`) VALUES
(3, 'Accessibility/WCAG'),
(2, 'CSS3 Grid/Flexbox'),
(1, 'HTML5'),
(4, 'UI/UX Research');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) DEFAULT 'manager',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$dQcak/AuWxNhqUDXS9IWCOridM.e0EKb4MCXlRKfp4ljkxOGoYwGq', 'manager', '2026-11-20 02:08:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about`
--
ALTER TABLE `about`
  ADD PRIMARY KEY (`member_id`),
  ADD UNIQUE KEY `up_about_student_id` (`student_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `eoi`
--
ALTER TABLE `eoi`
  ADD PRIMARY KEY (`EOInumber`);

--
-- Indexes for table `eoi_skills`
--
ALTER TABLE `eoi_skills`
  ADD PRIMARY KEY (`EOInumber`,`skill_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`job_ref`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `job_requirements`
--
ALTER TABLE `job_requirements`
  ADD PRIMARY KEY (`req_id`),
  ADD UNIQUE KEY `uq_job_req_order` (`job_ref`,`req_type`,`sort_order`),
  ADD KEY `job_ref` (`job_ref`);

--
-- Indexes for table `member_contributions`
--
ALTER TABLE `member_contributions`
  ADD PRIMARY KEY (`contribution_id`),
  ADD UNIQUE KEY `uq_member_project_part` (`member_id`,`project_part`);

--
-- Indexes for table `member_quotes`
--
ALTER TABLE `member_quotes`
  ADD PRIMARY KEY (`quote_id`),
  ADD UNIQUE KEY `uq_member_lang` (`member_id`,`language_code`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`skill_id`),
  ADD UNIQUE KEY `skill_name` (`skill_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about`
--
ALTER TABLE `about`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `eoi`
--
ALTER TABLE `eoi`
  MODIFY `EOInumber` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `job_requirements`
--
ALTER TABLE `job_requirements`
  MODIFY `req_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `member_contributions`
--
ALTER TABLE `member_contributions`
  MODIFY `contribution_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `member_quotes`
--
ALTER TABLE `member_quotes`
  MODIFY `quote_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `eoi_skills`
--
ALTER TABLE `eoi_skills`
  ADD CONSTRAINT `eoi_skills_ibfk_1` FOREIGN KEY (`EOInumber`) REFERENCES `eoi` (`EOInumber`) ON DELETE CASCADE,
  ADD CONSTRAINT `eoi_skills_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`);

--
-- Constraints for table `jobs`
--
ALTER TABLE `jobs`
  ADD CONSTRAINT `jobs_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`);

--
-- Constraints for table `job_requirements`
--
ALTER TABLE `job_requirements`
  ADD CONSTRAINT `job_requirements_ibfk_1` FOREIGN KEY (`job_ref`) REFERENCES `jobs` (`job_ref`);

--
-- Constraints for table `member_contributions`
--
ALTER TABLE `member_contributions`
  ADD CONSTRAINT `member_contributions_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `about` (`member_id`);

--
-- Constraints for table `member_quotes`
--
ALTER TABLE `member_quotes`
  ADD CONSTRAINT `fk_quotes_member` FOREIGN KEY (`member_id`) REFERENCES `about` (`member_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
