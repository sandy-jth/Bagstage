
<div align="center">

# BAGSTAGE

### Vintage Designer Bags — Full-Stack E-commerce

A modern e-commerce web application combining vintage fashion with full-stack web development.

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=node.js&logoColor=white)
![Express](https://img.shields.io/badge/Express-000000?style=for-the-badge&logo=express&logoColor=white)
![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=for-the-badge&logo=mariadb&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)

**Jönköping University | Web Development | 2026**

</div>

---

## Overview

Bagstage is a full-stack e-commerce web application designed for browsing vintage designer bags.

Developed collaboratively as part of the Web Development course at Jönköping University, the project combines a modern user interface with a REST API, relational database, user authentication and role-based administration.

<img src="screenshots/homepage.png" alt="Bagstage homepage" width="100%">

---

## Key Features

### Customer Features

- Dynamic product catalogue
- Product search and advanced filtering
- Detailed product information
- Shopping cart with automatic price calculation
- Persistent shopping cart using local storage
- User registration and authentication
- Personal favourites stored in the database

### Administration Features

- Role-based administrator access
- Add, edit and delete products
- Product catalogue management
- Protected API endpoints

---

## Screenshots

### Product Catalogue

<img src="screenshots/products.png" alt="Product catalogue" width="100%">

### Product Details and Filtering

<table>
  <tr>
    <td align="center"><b>Product Details</b></td>
    <td align="center"><b>Product Filtering</b></td>
  </tr>
  <tr>
    <td><img src="screenshots/product-details.png" width="100%" alt="Product details"></td>
    <td><img src="screenshots/filter.png" width="100%" alt="Product filtering"></td>
  </tr>
</table>

### Shopping Cart and Favourites

<table>
  <tr>
    <td align="center"><b>Shopping Cart</b></td>
    <td align="center"><b>Favourites</b></td>
  </tr>
  <tr>
    <td><img src="screenshots/shopping-cart.png" width="100%" alt="Shopping cart"></td>
    <td><img src="screenshots/favorites.png" width="100%" alt="Favourites"></td>
  </tr>
</table>

### Authentication

<img src="screenshots/login.png" alt="User authentication" width="100%">

### Administration Panel

<table>
  <tr>
    <td><img src="screenshots/admin1.png" width="100%" alt="Administration panel"></td>
    <td><img src="screenshots/admin2.png" width="100%" alt="Product management"></td>
  </tr>
</table>

---

## Technology Stack

| Area | Technologies |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Backend | Node.js, Express.js |
| Database | MariaDB, SQL |
| API | REST API, JSON, Fetch API |
| Authentication | bcrypt, Cookies, Sessions |
| Development Tools | Docker, Visual Studio Code |
| Version Control | Git, GitHub |

## Security

- Password hashing with bcrypt
- Session-based authentication and HTTP-only cookies
- Role-based access control
- Parameterised SQL queries
- HTML escaping and restricted CORS
- Environment variables for database credentials

---

## Getting Started

**Requirements:** Node.js, npm, MariaDB and VS Code with Live Server.

### 1. Clone and install

```bash
git clone https://github.com/sandy-jth/Bagstage.git
cd Bagstage
npm install
```

### 2. Configure the database

Start MariaDB and import `database.sql` into a fresh database environment.

```bash
mariadb -u root -p < database.sql
```

Create a local `.env` file:

```bash
cp .env.example .env
```

Update the environment variables with your database credentials.

### 3. Run the application

```bash
node server/server.js
```

Open `index.html` using Live Server.

- Frontend: http://127.0.0.1:5500
- Backend: http://127.0.0.1:3000

For local admin access, register a test account and assign it the admin role in the database.

---

## Learning Outcomes

- Full-stack development and REST API design
- Relational databases and CRUD operations
- Authentication and authorisation
- Asynchronous JavaScript and DOM manipulation
- Collaborative development and problem-solving

---

## About the Project

A collaborative university project developed by two students in the Software Development and Mobile Platforms programme at Jönköping University.

[GitHub](https://github.com/sandy-jth) · [LinkedIn](https://www.linkedin.com/in/sandy-kordi)

This is a non-commercial educational project, not intended for production use. Product imagery is AI-generated, and the project is not affiliated with any featured designer brands.

---

<div align="center">

**BAGSTAGE**

Where vintage fashion meets technology.

Jönköping University — 2026

</div>
