# Course Management System (`a2-web`)

Full-stack AASTMT Computer Engineering University Portal backed by **PostgreSQL 18 (`edubot_db`)**, **ASP.NET Core 8 Web API**, and **React + Vite**.

## Quick Start (One Click)

Double-click **`start.bat`** (or run `.\start.bat` in PowerShell). It automatically:
1. Installs frontend packages if needed.
2. Starts the .NET API at `http://localhost:5249` connected to PostgreSQL `edubot_db` (`localhost:5432`).
3. Starts the Vite frontend at `http://localhost:5173`.
4. Opens the app in your browser.

## Database (`edubot_db` on PostgreSQL 18)

Loaded from `EduBot_Dataset_v1.2` (`schema_postgres.sql` + `seed_postgres.sql`):
- **1,027 users** (7 Admins, 10 Advisors, 5 Professors, 5 Instructors, 1,000 Students)
- **83 courses** & **81 prerequisites**
- **775 course offerings** & **31,821 enrollments**
- **25,910 student transcripts**, **6,000 advising tickets**, plus `refresh_tokens` and Hangfire tables.

## URLs

- **Frontend:** http://localhost:5173
- **Swagger API Docs:** http://localhost:5249/swagger
- **Hangfire Dashboard:** http://localhost:5249/hangfire

## Demo Accounts

| Role | Email / ID | Password |
|---|---|---|
| Admin | `admin@aast.edu` (or `Admin`) | `Admin123!` |
| Professor | `abdelrahman.habib@aast.edu` (or `EMP090128`) | `Instructor123!` |
| Advisor | `haya.darwish@aast.edu` (or `EMP080129`) | `Instructor123!` |
| Student | `201003465` (`hana.ashour@student.aast.edu`) | `Student123!` |
