#  Software License Key Vault for my University
### Database Management Systems (DBS) Semester Project

![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![Express.js](https://img.shields.io/badge/Express.js-000000?style=for-the-badge&logo=express&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)
![Oracle](https://img.shields.io/badge/Oracle-F80000?style=for-the-badge&logo=oracle&logoColor=white)

## Overview

**Software License Key Vault** is a Database Management Systems semester project designed to securely manage software licenses and activation keys. The system stores software information, license keys, vendors, users, and activation records while ensuring data integrity and efficient database operations.

---

## Features

- **Product Management:** Store and manage software product information.
- **Key Vault:** Securely generate and manage software license keys.
- **Access Control:** User registration, authentication, and vendor management.
- **Tracking:** Maintain detailed license activation records.
- **Robust Architecture:** Secure relational database design with primary/foreign keys and constraints.
- **Dual Support:** Complete SQL scripts provided for both MySQL and Oracle databases.

---

## Technologies Used

- **Backend:** Node.js, Express.js
- **Database:** MySQL, Oracle SQL
- **Languages:** SQL, JavaScript
- **Frontend/UI:** HTML, CSS, JavaScript (served via Public directory)

---

## Project Structure

\`\`\`text
DBS-PROJECT
│
├── public/                # Frontend static files (HTML, CSS, JS)
├── node_modules/          # Project dependencies
├── mysql_schema.sql       # SQL script for MySQL database setup
├── oracle_schema.sql      # SQL script for Oracle database setup
├── server.js              # Entry point for the Node.js backend
├── package.json           # Node.js project metadata
└── README.md              # Project documentation
\`\`\`

---

## Installation & Setup

### 1. Prerequisites
Ensure you have the following installed on your machine:
- [Node.js](https://nodejs.org/) (v14 or higher)
- [MySQL](https://www.mysql.com/) or Oracle Database
- Git

### 2. Clone the Repository
\`\`\`bash
git clone https://github.com/abdullahaz-create/DBS-PROJECT.git
cd DBS-PROJECT
\`\`\`

### 3. Install Dependencies
\`\`\`bash
npm install
\`\`\`

### 4. Database Configuration
Before running the server, you need to set up the database:
1. Open your preferred SQL client (e.g., MySQL Workbench or Oracle SQL Developer).
2. Execute the queries inside either `mysql_schema.sql` or `oracle_schema.sql` to create the tables and relationships.
3. Create a `.env` file in the root directory and add your database credentials:

\`\`\`env
DB_HOST=localhost
DB_USER=your_username
DB_PASSWORD=your_password
DB_NAME=license_vault
PORT=3000
\`\`\`

### 5. Run the Project
\`\`\`bash
node server.js
\`\`\`
*The server will start on `http://localhost:3000` (or your configured port).*

---

## Database Components Implemented

- **Normalized Schema:** Designed up to 3NF to eliminate data redundancy.
- **Keys:** Strict implementation of Primary and Foreign Keys for relational mapping.
- **Constraints:** Use of `NOT NULL`, `UNIQUE`, and `CHECK` constraints to ensure data validity.
- **Stored Procedures & Triggers:** (Add a brief note here if you used these).
- **Complex Queries:** Implementations of `JOIN`s, aggregations, and subqueries for reporting.

---

## Learning Outcomes

This project demonstrates practical knowledge in:
- Entity-Relationship (ER) Modeling
- Relational Database Design & Normalization
- Advanced SQL Programming
- Integrating a backend (Node.js/Express) with a relational DBMS
- Enforcing Data Integrity and Security

---

## Author

**Abdullah Zahid**  
*Bachelor of Software Engineering*  
University of Engineering and Technology (UET) Taxila

---

## License

This project is developed for educational purposes as part of the **Database Management Systems (DBS)** coursework.
