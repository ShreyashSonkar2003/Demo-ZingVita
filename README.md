# 🌿 ZingVita - Full Stack E-Commerce Platform

A modern full-stack e-commerce web application built using **Java, Spring MVC, Hibernate, JSP, MySQL, and Maven**, designed to provide a secure and seamless online shopping experience for ZingVita Moringa products.

> **⚠️ Note:** This repository is intended for portfolio and demonstration purposes. The production backend, deployment configuration, sensitive credentials, and certain proprietary implementation details are not included.

---

## 📌 Overview

ZingVita is a Java-based e-commerce application developed following the **Model-View-Controller (MVC)** architecture. The project focuses on secure authentication, responsive user experience, shopping cart management, order processing, and production-oriented web development practices.

---

## ✨ Features

* Responsive Landing Page
* User Registration & Login
* Google OAuth Authentication
* Product Catalogue
* Product Details
* Shopping Cart
* Secure Checkout Flow
* Order Success Page
* Contact Form
* User Profile
* Session Management
* CSRF Protection
* Responsive UI for Desktop & Mobile
* Modern UI/UX Design

---

## 🛠 Tech Stack

### Backend

* Java
* Spring MVC
* Hibernate (JPA)
* JDBC
* Maven

### Frontend

* JSP
* HTML5
* CSS3
* Bootstrap 5
* JavaScript
* JSTL

### Database

* MySQL

### Authentication

* Google OAuth
* Session-based Authentication

## 💳 Payment Gateway

The application integrates **Razorpay Payment Gateway** to provide a secure and seamless online payment experience.

### Features

* Secure Online Payments
* Razorpay Checkout Integration
* Order Payment Processing
* Payment Verification
* Transaction Success Flow
* Order Confirmation Page

### Development Tools

* IntelliJ IDEA
* Apache Tomcat
* MySQL Workbench
* Git
* GitHub
* Maven

---

## 📂 Project Architecture

The project follows the **Spring MVC (Model-View-Controller)** architecture.

```
ZingVita
│
├── Controllers
│     ├── Authentication Controller
│     ├── Product Controller
│     ├── Cart Controller
│     ├── Checkout Controller
│     ├── Profile Controller
│     └── Contact Controller
│
├── Services
│
├── DAO / Repository
│
├── Hibernate Entities
│
├── JSP Views
│
├── Static Resources
│     ├── CSS
│     ├── JavaScript
│     └── Images
│
└── MySQL Database
```

---

## 📄 Project Structure

```
src
├── main
│   ├── java
│   │   ├── controller
│   │   ├── service
│   │   ├── dao
│   │   ├── entity
│   │   ├── config
│   │   └── util
│   │
│   ├── resources
│   │
│   └── webapp
│       ├── WEB-INF
│       ├── assets
│       ├── css
│       ├── js
│       └── views
│
pom.xml
```

---

## 🗄 Database

Database used:

* MySQL

The application stores information related to:

* Users
* Products
* Shopping Cart
* Orders
* Contact Messages

Hibernate ORM is used for object-relational mapping between Java entities and the MySQL database.

---

## 🔐 Security Features

* CSRF Protection
* Secure Session Management
* Input Validation
* Content Security Policy (CSP)
* Security Headers
* Google OAuth Authentication
* Server-side Validation
* MVC-based Request Handling

---

## 👨‍💻 MVC Workflow

```
Browser

↓

Spring MVC Controller

↓

Service Layer

↓

DAO / Hibernate

↓

MySQL Database

↓

Response

↓

JSP View

↓

Browser
```

---

## 📦 Maven

Dependency management is handled using **Apache Maven**.

The project uses a `pom.xml` file for:

* Spring MVC
* Hibernate
* MySQL Connector
* JSTL
* Google OAuth dependencies
* Razorpay SDK
* Servlet APIs
* Additional project libraries

---

## 📱 User Modules

### Authentication

* User Registration
* User Login
* Google Sign In
* Logout

### Shopping

* Browse Products
* View Product Details
* Add to Cart
* Checkout
* Order Confirmation

### User

* Profile
* Order History
* Session Management

### Contact

* Contact Form
* Customer Support

---

## 📸 Screenshots

Screenshots will be added soon.

---

## 🚀 Deployment Status

Current Status:

* ✅ Development Completed
* ✅ Local Testing Completed
* ✅ Responsive UI Implemented
* ✅ Google OAuth Integrated
* ✅ Razorpay Integration Completed
* 🔄 Production Deployment In Progress

---

## 🔮 Future Improvements

* Email Notifications
* Order Tracking
* Product Reviews
* Wishlist
* Admin Dashboard Enhancements
* Inventory Management
* Performance Optimisation

---

## 🤝 Contributing

This repository is intended as a portfolio showcase. Contributions, suggestions, and feedback are welcome.

---

## 📜 License

This project is shared for educational and portfolio purposes.

---

## 👤 Author

**Shreyash Sonkar**

Software Developer

GitHub: https://github.com/ShreyashSonkar2003

LinkedIn: https://www.linkedin.com/in/shreyashsonkar/
