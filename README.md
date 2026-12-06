# NexEdu Technologies — Corporate Recruitment & HR Management System

> **COS10026 — Web Technologies Project (Part 2: Server-Side PHP & MySQL)**  
> **Institution:** Swinburne University of Technology  
> **Methodology:** Agile / Scrum (Jira-tracked Sprints & GitHub Feature-Branch Workflow)  
> **Repository:** [https://github.com/vupaswin/NexEdu-Project](https://github.com/vupaswin/NexEdu-Project)  
> **Jira Project Board:** [NEX — NexEdu Project](https://nextgentechx.atlassian.net/jira/software/projects/NEX/summary)

---

## 1. Abstract & Academic Context

**NexEdu Technologies** is a full-stack, database-driven corporate recruitment and Human Resources (HR) management web application developed for **COS10026 (Web Technologies Project)**. Building upon the static HTML5/CSS3 prototype from Part 1, Part 2 transitions the platform into a modular, server-side rendered **PHP 8** and **MySQL** architecture.

The system addresses two primary user workflows:
1. **Candidate Portal:** Prospective applicants can explore company divisions (`index.php`), search open positions dynamically (`jobs.php`), learn about the engineering team (`about.php`), and submit validated Expressions of Interest (`apply.php` $\rightarrow$ `process_eoi.php`).
2. **HR Management Portal:** Authenticated HR managers (`login.php` / `logout.php`) can review, filter, sort, update status (`New`, `Current`, `Final`), and delete applicant records (`manage.php`).

---

## 2. Team Members & Division of Responsibilities

Our team collaborated using an Agile/Scrum workflow, dividing ownership across frontend semantics, backend persistence, security, and release hygiene:

| Student ID | Full Name | Part 1 Role & Contributions | Part 2 Role & Contributions |
| :--- | :--- | :--- | :--- |
| **106217835** | **Anh Vu Pham** | **Backend & Architecture Lead** — Designed `index.html`, `styles.css` layout system, `settings.php`, and security architecture. | **Team Lead & Backend Architect** — Authored the Part 2 Master Blueprint & Jira plan; built session auth (`login.php`), the HR Management Portal (`manage.php`), job search filtering, and Sprint 6 QA (`NEX-127`, `NEX-128`). |
| **106913366** | **Nguyen Cao Minh Tat** | **Team Visuals & Jira Scrum Master** — Developed `about.html` with nested lists, team portrait (<300 KB), and styled tables. | **Dynamic About & Contribution DB** — Seeded the `about` table and dynamically rendered member profiles in `about.php`. |
| **106638368** | **Ho Kim Hoan Nguyen** | **Information Architecture & Semantic Expert** — Developed `jobs.html` with semantic HTML5, `<aside>`, and syntax validation. | **Dynamic Job Catalog Rendering** — Implemented dynamic MySQL job loading and keyword search in `jobs.php`. |
| **106913272** | **Anh Quan Nguyen** | **Form Logic & Accessibility Lead** — Developed `apply.html` with Flexbox, HTML5 validation, `<fieldset>`, and keyboard accessibility. | **EOI Processing & Server-Side Validation** — Implemented `eoi` table creation, GET-access guards, server-side validation, and insertion in `process_eoi.php`. |

---

## 3. Agile / Scrum & Git Collaboration Workflow

To maintain code quality and prevent merge conflicts across 4 developers:
- **Jira Ticket-Driven Development:** Every task and bug fix is tracked on the team's Jira board (`NEX-*` tickets) with explicit Acceptance Criteria (ACs).
- **Feature-Branch Strategy:** Developers branch off `main` using the ticket key (e.g., `NEX-127`, `NEX-128`), implement and test locally, and open a Pull Request for peer review before merging.
- **Modular Includes:** Shared UI components (`modules/header.inc`, `modules/nav.inc`, `modules/footer.inc`, `modules/active_page.inc`) ensure consistent navigation and active-page highlighting across all PHP views.

---

## 4. System Architecture & Directory Structure

```text
NexEdu-Project/
├── index.php            # Company overview, departmental allocation table, and hero showcase
├── jobs.php             # Dynamic job catalog with parameterized keyword search
├── apply.php            # Accessible 16-field EOI application form
├── process_eoi.php      # Server-side validation, sanitization, and MySQL insertion
├── about.php            # Dynamic team contributions (from `about` table) & cultural table
├── login.php            # Session-based HR manager authentication
├── logout.php           # Session termination handler
├── manage.php           # Authenticated HR management portal (filter, sort, update, delete)
├── settings.php         # Centralized MySQL connection configuration
├── modules/
│   ├── active_page.inc  # Active navigation state helper
│   ├── header.inc       # Shared <head> metadata and page banner
│   ├── nav.inc          # Shared primary navigation bar
│   └── footer.inc       # Shared semantic footer
├── styles/
│   └── styles.css       # Unified responsive stylesheet (WCAG contrast & 375px mobile support)
├── images/              # Optimized visual assets
└── sql/
    └── nexedu-db.sql    # 3NF relational schema (10 tables: about, member_contributions, member_quotes, departments, jobs, job_requirements, eoi, skills, eoi_skills, users) and seed data
```

---

## 5. Security, Accessibility & Quality Assurance

- **SQL Injection Prevention:** All user-supplied inputs (e.g., job search queries, EOI submissions, HR filters) are processed using parameterized queries (`mysqli_prepare` / `mysqli_stmt_bind_param`).
- **XSS Mitigation:** Dynamic database output is escaped with `htmlspecialchars()` prior to rendering.
- **Session Access Control:** `manage.php` enforces `$_SESSION` authentication guards, redirecting unauthenticated requests to `login.php`.
- **WCAG & Responsive Design:**
  - Data tables in `index.php` and `about.php` are wrapped in `.table-wrap` (`overflow-x: auto`) to guarantee zero horizontal page overflow at `375px` mobile width.
  - Inline links retain underlines for clear visual affordance.
- **100% Relative Paths:** All internal links, form actions, stylesheets, and images use relative paths so the application runs immediately when extracted into any subdirectory.

---

## 6. Local Deployment & Marker Verification Guide

1. **Environment:** Install XAMPP, Laragon, or WAMP (PHP 8.x + MySQL/MariaDB + Apache).
2. **Extract:** Place `NexEdu-Project/` inside your web server's document root (e.g., `htdocs/NexEdu-Project/`).
3. **Database Import:**
   - Start Apache and MySQL.
   - Create a database named `nexedu-db` in phpMyAdmin.
   - Import `sql/nexedu-db.sql`.
4. **Verify `settings.php`:**
   ```php
   $host   = "localhost";
   $user   = "root";
   $pwd    = "";
   $sql_db = "nexedu-db";
   ```
5. **Launch:** Navigate to `http://localhost/NexEdu-Project/index.php`.
6. **HR Manager Portal Demo Credentials (`login.php` $\rightarrow$ `manage.php`):**
   - **Username:** `admin`
   - **Password:** `admin` (stored as a bcrypt hash in the `users` table)
