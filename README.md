# 🚗 Vehicle Rental System – Database Design & SQL Queries

## 📌 Overview & Objectives

This project demonstrates database design and SQL query skills using a simplified **Vehicle Rental System**.

### By completing this project, I learned to:
- Design ERD with **1–1, 1–Many, Many–1** relationships
- Use **Primary Keys (PK)** and **Foreign Keys (FK)**
- Write SQL queries using **JOIN, EXISTS, WHERE, GROUP BY, HAVING**

---

## 🧠 System Overview

The system manages:
- **Users**
- **Vehicles**
- **Bookings**

---

## 🏗️ Database Design & Business Logic

### ✅ Users Table Must Store
- Role (`Admin`, `Customer`)
- Name, Email, Password, Phone Number
- Email must be **unique**

### ✅ Vehicles Table Must Store
- Vehicle name
- Vehicle type (`car`, `bike`, `truck`)
- Model
- Registration number (**unique**)
- Rental price per day
- Availability status (`available`, `rented`, `maintenance`)

### ✅ Bookings Table Must Store
- User who made the booking (FK)
- Vehicle booked (FK)
- Rental start date & end date
- Booking status (`pending`, `confirmed`, `completed`, `cancelled`)
- Total cost

---

## 📊 Part 1: ERD Design

### 📌 Entities
- **Users**
- **Vehicles**
- **Bookings**

### 🔑 Primary Keys
- `users.user_id`
- `vehicles.vehicle_id`
- `bookings.booking_id`

### 🔗 Foreign Keys
- `bookings.user_id → users.user_id`
- `bookings.vehicle_id → vehicles.vehicle_id`

### 🔄 Relationships
- **One-to-Many:** Users → Bookings  
- **Many-to-One:** Bookings → Vehicles  
- **Logical One-to-One:** Each booking connects exactly one user and one vehicle

### 📝 ERD Tool
- Designed using **drawsql**
- Public shareable ERD link: [View ERD](https://drawsql.app/teams/iktushar01/diagrams/vehicle-rental-system)

---

## 🧱 Database Schema (SQL)

### Users Table
```sql
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  role VARCHAR(20) CHECK (role IN ('Admin', 'Customer')),
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(20)
);
```

### Vehicles Table
```sql
CREATE TABLE vehicles (
  vehicle_id SERIAL PRIMARY KEY,
  vehicle_name VARCHAR(100),
  vehicle_type VARCHAR(20),
  model VARCHAR(50),
  registration_number VARCHAR(50) UNIQUE,
  rental_price_per_day DECIMAL(10,2),
  availability_status VARCHAR(20)
);
```

### Bookings Table
```sql
CREATE TABLE bookings (
  booking_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users(user_id),
  vehicle_id INT REFERENCES vehicles(vehicle_id),
  start_date DATE,
  end_date DATE,
  booking_status VARCHAR(20),
  total_cost DECIMAL(10,2)
);
```

---

## 🧪 Part 2: SQL Queries

### 🔹 Query 1: JOIN
Retrieve booking info with customer & vehicle name

```sql
SELECT 
    users.name,
    vehicles.vehicle_name,
    bookings.start_date,
    bookings.end_date,
    bookings.booking_status,
    bookings.total_cost
FROM bookings
JOIN users
ON bookings.user_id = users.user_id
JOIN vehicles
ON bookings.vehicle_id = vehicles.vehicle_id;
```

### 🔹 Query 2: EXISTS
Find vehicles that have never been booked

```sql
SELECT *
FROM vehicles
WHERE vehicle_id NOT IN (
    SELECT vehicle_id
    FROM bookings
);
```

### 🔹 Query 3: WHERE
Retrieve all available vehicles of a specific type (Car)

```sql
SELECT *
FROM vehicles
WHERE vehicle_type = 'car'
AND availability_status = 'available';
```

### 🔹 Query 4: GROUP BY & HAVING
Vehicles with more than 2 bookings

```sql
SELECT 
    vehicles.vehicle_name,
    COUNT(bookings.booking_id)
FROM vehicles
JOIN bookings
ON vehicles.vehicle_id = bookings.vehicle_id
GROUP BY vehicles.vehicle_name
HAVING COUNT(bookings.booking_id) > 2;
```
