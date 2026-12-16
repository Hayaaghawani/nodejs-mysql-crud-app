# Node.js MySQL CRUD App

A server-rendered CRUD (Create, Read, Update, Delete) application built with **Node.js**, **Express.js**, **EJS**, and **MySQL**. This project demonstrates how to connect a Node.js backend with a MySQL database to perform database operations through a simple user management system.

> 🚀 Built as part of my **#100DaysOfCode** challenge (Day 30).

## Project History

This repository was forked from [ViditzPandey/nodejs-mysql-crud-app](https://github.com/ViditzPandey/nodejs-mysql-crud-app) on December 16, 2026. The original project ran directly on Node.js and MySQL; Docker and Docker Compose support were added to this fork on the same day.

Both workflows are documented below: the original local setup and the newer containerized setup.

---

## ✨ Features

- 🏠 Home page displaying the total number of users
- ➕ Create a new user
- 👥 View all users
- ✏️ Update a user's username
- 🗑️ Delete a user
- 🔒 Password verification before updating or deleting a user
- 🆔 UUID-based unique user IDs
- 🎲 Generate dummy users using Faker.js
- 📝 Server-side rendering using EJS
- 🔄 Method Override support for PATCH and DELETE requests

---

## 🛠️ Tech Stack

### Backend
- Node.js
- Express.js

### Database
- MySQL
- mysql2

### Containerization
- Docker
- Docker Compose

### Frontend
- EJS
- HTML
- CSS

### Other Packages
- Faker.js
- UUID
- Method Override

---

## 📂 Project Structure

```
.
├── views/
│   ├── home.ejs
│   ├── showUsers.ejs
│   ├── new.ejs
│   ├── edit.ejs
│   └── delete.ejs
│
├── schema.sql
├── index.js
├── package.json
├── Dockerfile
├── compose.yaml
├── .dockerignore
├── .env.example
└── readme.md
```

---

## ⚙️ Installation

### Before Docker: Run locally

Use this workflow to run Node.js and MySQL directly on your machine.

### 1. Clone the repository

```bash
git clone https://github.com/Hayaaghawani/nodejs-mysql-crud-app.git
```

### 2. Navigate to the project

```bash
cd nodejs-mysql-crud-app
```

### 3. Install dependencies

```bash
npm install
```

### 4. Create the MySQL database

Create a database named:

```sql
instagram
```

Then execute your `schema.sql` file.

---

### 5. Configure database credentials

Copy `.env.example` to `.env`. For a local MySQL server, set `DB_HOST=localhost`
and configure `DB_USER`, `DB_PASSWORD`, and `DB_NAME` to match your database.

### 6. Start the server

```bash
npm start
```

Or run it with nodemon:

```bash
nodemon index.js
```

Open your browser and visit:

```
http://localhost:3000
```

### After Docker: Run with Docker Compose

Docker support was added to this fork on December 16, 2026. This workflow starts
the app and MySQL together; the database schema is loaded automatically when
the MySQL data volume is first created.

1. Install Docker with Docker Compose.
2. Copy `.env.example` to `.env`.
3. Set `DB_USER`, `DB_PASSWORD`, `DB_NAME`, and `MYSQL_ROOT_PASSWORD` in `.env`.
   Use `DB_NAME=instagram` to match the local setup above. Compose sets
   `DB_HOST=db` for the application.
4. Build and start the services:

```bash
docker compose up --build -d
```

Open [http://localhost:3000](http://localhost:3000). To stop the services while
keeping the database data, run:

```bash
docker compose down
```

The database is stored in a named Docker volume. To also remove that data when
stopping the services, run `docker compose down -v`.

---

## 📌 Routes

| Method | Route | Description |
|---------|-------|-------------|
| GET | `/` | Home page |
| GET | `/user` | View all users |
| GET | `/user/new` | Create user form |
| POST | `/user/new` | Add new user |
| GET | `/user/:id/edit` | Edit user form |
| PATCH | `/user/:id` | Update username |
| GET | `/user/:id/delete` | Delete confirmation page |
| DELETE | `/user/:id` | Delete user |

---

## 📚 What I Learned

Through this project, I learned how to:

- Connect Node.js with MySQL
- Perform CRUD operations using SQL
- Build server-rendered applications with Express and EJS
- Handle form submissions
- Use Method Override for PATCH and DELETE requests
- Generate UUIDs for unique identifiers
- Create dummy data using Faker.js
- Debug SQL queries and database connection issues
- Organize backend routes and database interactions

---

## 🚧 Future Improvements

- Hash passwords using **bcrypt**
- Use parameterized queries to prevent SQL injection
- Add input validation
- Improve UI/UX
- Implement authentication and sessions
- Follow the MVC architecture
- Add pagination and search functionality
- Deploy the application

---

## 🤝 Contributing

Contributions, suggestions, and feedback are welcome.

Feel free to fork this repository and submit a pull request.

---

## 📬 Connect With Me

If you have any feedback or suggestions, feel free to connect with me on LinkedIn or explore more of my projects on GitHub.

---

## ⭐ Support
If you found this project helpful, consider giving it a ⭐ on GitHub!
