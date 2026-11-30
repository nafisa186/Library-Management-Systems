# Library Management System

A Java Servlet + JSP + MySQL web application starter project for the GUVI Galgotias Review 2.

## Technology stack
- Java 17
- Maven
- Jakarta Servlets 6.0
- JSP
- Apache Tomcat 10.1
- MySQL 8
- JDBC
- HTML and responsive CSS

## Features included
- Admin login with BCrypt password-hash verification
- Dashboard statistics
- Add, search and delete books
- Register and list students
- Issue and return books with database transactions
- Responsive navigation, forms and tables

## Requirements
1. JDK 17 or later
2. IntelliJ IDEA
3. MySQL Server and MySQL Workbench
4. Apache Tomcat 10.1
5. Maven (IntelliJ can use its bundled Maven)

## Setup
1. Open this folder in IntelliJ IDEA as a Maven project.
2. Wait for Maven to download dependencies.
3. In MySQL Workbench, run `database/library.sql`.
4. Set environment variables before starting IntelliJ:
   - `DB_USER` = your MySQL username (usually `root`)
   - `DB_PASSWORD` = your MySQL password
   - Optional `DB_URL` = `jdbc:mysql://localhost:3306/library_db?useSSL=false&serverTimezone=UTC`
5. Run `com.library.util.AdminSeed` once from IntelliJ. It creates/updates:
   - Username: `admin`
   - Temporary password: `ChangeMe123!`
6. Change the temporary password before using this outside a local demo.
7. Configure Tomcat 10.1 in IntelliJ and deploy the WAR exploded artifact.
8. Start Tomcat and open `http://localhost:8080/LibraryManagementSystem/`.

## IntelliJ deployment
- Run > Edit Configurations > + > Tomcat Server > Local.
- Add the `LibraryManagementSystem:war exploded` artifact in Deployment.
- Set the application context to `/LibraryManagementSystem`.

## Notes
- The database password is read from environment variables and is not stored in source code.
- Do not commit passwords, API keys, or personal data to GitHub.
- This is a Review 2 starter implementation. Test all functions locally and capture your own screenshots before submission.
- For production use, add CSRF protection, stronger session settings, role management, audit logging and additional validation.
