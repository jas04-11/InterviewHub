# Interview Hub

## 📌 Project Overview
Interview Hub is a web-based application that allows users to share and explore interview experiences in a structured manner. The platform helps students and job seekers prepare for interviews by learning from real-world experiences shared by others.

---

## 🚀 Features
- User Registration and Login  
- Secure Session Management  
- Add Interview Experience  
- View All Interview Posts  
- Update Own Posts  
- Delete Own Posts  
- User Profile Dashboard  
- Navigation System  

---

## 🛠 Tech Stack
- **Frontend:** HTML, CSS, JSP  
- **Backend:** Java Servlets  
- **Database:** MySQL  
- **Connectivity:** JDBC  
- **Server:** Apache Tomcat  
- **IDE:** NetBeans  

---

## 🗄 Database Setup

### Create Database
CREATE DATABASE interviewhub;
USE interviewhub;
Users Table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
Posts Table
CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    company VARCHAR(100),
    role VARCHAR(100),
    experience TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
### ▶️ How to Run the Project
Install Apache Tomcat
Open project in NetBeans IDE
Configure MySQL database
Update database credentials in DBConnection.java
Add MySQL Connector JAR to project libraries
Deploy the project on Tomcat Server
Run the application

### 🌐 Open in browser:

http://localhost:8080/InterviewHub/
### 🔄 Project Workflow
User registers
User logs in
Session is created
User accesses dashboard
User can add, update, delete posts
User views profile
User logs out

### Snapshots
<img width="482" height="444" alt="image" src="https://github.com/user-attachments/assets/72b7fdb3-2d61-4b8e-9261-61f8dfcc1f99" />
<img width="482" height="446" alt="image" src="https://github.com/user-attachments/assets/85a89562-5786-4530-a591-8ca1832f92af" />
<img width="841" height="392" alt="image" src="https://github.com/user-attachments/assets/ec4b22a6-c796-4a94-a528-8bde2750c6f9" />
<img width="835" height="419" alt="image" src="https://github.com/user-attachments/assets/3768eeb9-aed0-431a-9f6b-976e3332560a" />
<img width="940" height="430" alt="image" src="https://github.com/user-attachments/assets/a5b71ec7-7fc1-4172-8f6e-7e408ef5c5e6" />

### 📚 Key Concepts Used
JSP for dynamic pages
Servlets for backend logic
JDBC for database connectivity
Session handling for authentication
CRUD operations
### 🔮 Future Enhancements
Search and filter functionality
Like and comment system
Admin panel
Improved UI using modern frameworks
Mobile application version
### 👩‍💻 Author
Jasleen Kaur
MCA Student, Chandigarh University
