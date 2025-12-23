# 🚗 # Vehicle Rental Database (PostgreSQL)

This project demonstrates a simple **Vehicle Rental Management System** using **PostgreSQL**. It includes table schemas, ERD relationships and SQL queries for managing users, vehicles, and rental bookings.  

---

## 🔗 ERD Design
> **Database Diagram:** *https://drawsql.app/teams/personal-4116/diagrams/vehicle-rental-system*

---

## 🗄️ Database Schema

### 1️⃣ Users Table
Stores users and their roles.

| Column   | Type         | Description |
|----------|--------------|-------------|
| user_id | SERIAL (PK) | unique |
| name | VARCHAR(100) |  |
| email | VARCHAR(150) | unique |
| password | TEXT |  |
| phone | VARCHAR(20) |  |
| role | VARCHAR(20) | `Admin` or `Customer` |

---

### 2️⃣ Vehicles Table
Stores vehicle details.

| Column | Type | Description |
|--------|------|-------------|
| vehicle_id | SERIAL (PK) |  |
| vehicle_name | VARCHAR(100) |  |
| type | VARCHAR(20) | `car`, `bike`, `truck` |
| model | VARCHAR(100) |  |
| registration_number | VARCHAR(100) | unique |
| daily_rent_price | INT |  |
| availability_status | VARCHAR(20) | `available`, `rented`, `maintenance` |

---

### 3️⃣ Bookings Table
Stores booking records.

| Column | Type | Description |
|------|------|------------|
| booking_id | SERIAL (PK) | unique |
| user_id | INT (FK) | References `users(user_id)` |
| vehicle_id | INT (FK) | References `vehicles(vehicle_id)` |
| start_date | DATE |  |
| end_date | DATE |  |
| status | VARCHAR(20) | `pending`, `confirmed`, `completed`, `cancelled` |
| total_cost | INT |  |

---

## 🛠️ Tech Stack
- **PostgreSQL**
- **Beekeeper**
- **DrawSQL**
