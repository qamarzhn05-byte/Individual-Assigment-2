# Profile Management System

**Course:** CSC584 Enterprise Programming – Individual Assignment 2

**Student Name:** AKMARUSAKINAH BINTI AZHAN

**Student ID:** 2026117845

## Project Description
The Profile Management System is a web application that stores and manages student
profile information in a database. It extends Assignment 1 (HTML, Servlet and JSP)
by adding a JavaBean, JDBC and a Java DB (Apache Derby) database. The application
follows the MVC (Model–View–Controller) concept.

| MVC | Component |
|-----|-----------|
| Model | `ProfileBean.java` |
| View | `index.jsp`, `add.jsp`, `profile.jsp`, `studentProfile.jsp`, `editProfile.jsp` |
| Controller | `ProfileServlet.java` (also handles the JDBC operations) |

## Technologies Used
- HTML, CSS
- Java Servlet
- JavaBean
- JSP and JSTL
- JDBC
- Java DB (Apache Derby)
- NetBeans IDE

## Implemented Features
- Add a new student profile (HTML form ? Servlet POST ? JDBC insert)
- Display the submitted profile after it is saved (`profile.jsp`)
- View all student profiles in a table (`index.jsp`)
- View an individual student profile with a user icon (`studentProfile.jsp`)
- **Option A – Search** profiles by Student ID or Name
- **Option B – Edit** profile information
- **Option C – Delete** profile records (with confirmation)
- **Option D – Filter** profiles by Programme and Hobbies
- Purple-themed, consistent interface across all pages

## Database
- Database name: `StudentProfilesDB`
- Table name: `Profile`
- The script is in `database.sql`

| Field | Type |
|-------|------|
| studentID | VARCHAR(20) (Primary Key) |
| name | VARCHAR(100) |
| programme | VARCHAR(100) |
| email | VARCHAR(100) |
| hobbies | VARCHAR(255) |
| introduction | VARCHAR(500) |

## How to Run
1. Open NetBeans and start the Java DB server (Services > Databases > Java DB > Start Server).
2. Create a database named `StudentProfilesDB` (user: `app`, password: `app`).
3. Connect to the database and run `database.sql`.
4. Open the project in NetBeans and make sure the **Java DB Driver** and **JSTL 1.1** libraries are added.
5. Clean and Build, then Run the project.

## Screenshots

### View All Profiles
![View all profiles](screenshots/index.png)

### Add Profile
![Add profile](screenshots/add.png)

### Profile Saved
![Profile saved](screenshots/profile.png)

### Individual Student Profile
![Student profile](screenshots/studentProfile.png)

### Search and Filter
![Search and filter](screenshots/filter.png)

### Edit Profile
![Edit profile](screenshots/edit.png)

### Delete Confirmation
![Delete](screenshots/delete.png)
