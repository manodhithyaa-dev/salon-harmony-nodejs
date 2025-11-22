-- -----------------------------------------------------
-- BillingSoftware Database Schema
-- -----------------------------------------------------

CREATE DATABASE salon_harmony;

USE salon_harmony;

CREATE TABLE branches (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  address TEXT,
  phone VARCHAR(20),
  email VARCHAR(150),
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL
) ENGINE=InnoDB;

CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20) UNIQUE,
  email VARCHAR(150),
  password VARCHAR(255) NOT NULL,
  role ENUM('admin','staff','reception') NOT NULL DEFAULT 'staff',
  status TINYINT DEFAULT 1,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE clients (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  email VARCHAR(150),
  gender ENUM('male','female','other'),
  dob DATE,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE services (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  name VARCHAR(150) NOT NULL,
  category VARCHAR(100),
  price DECIMAL(10,2),
  duration INT,
  gst_percent INT,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE staff (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  role VARCHAR(100),
  commission_type ENUM('percent','fixed'),
  commission_value DECIMAL(10,2),
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE appointments (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  client_id BIGINT,
  date DATE,
  time TIME,
  status ENUM('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  verified_via ENUM('none','whatsapp','email') DEFAULT 'none',
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id),
  FOREIGN KEY (client_id) REFERENCES clients(id)
) ENGINE=InnoDB;

CREATE TABLE appointment_services (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  appointment_id BIGINT,
  service_id BIGINT,
  staff_id BIGINT,
  price DECIMAL(10,2),
  qty INT DEFAULT 1,
  FOREIGN KEY (appointment_id) REFERENCES appointments(id),
  FOREIGN KEY (service_id) REFERENCES services(id),
  FOREIGN KEY (staff_id) REFERENCES staff(id)
) ENGINE=InnoDB;

CREATE TABLE bills (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  bill_no VARCHAR(50),
  branch_id BIGINT,
  client_id BIGINT,
  user_id BIGINT,
  subtotal DECIMAL(10,2),
  discount DECIMAL(10,2),
  gst_amount DECIMAL(10,2),
  total DECIMAL(10,2),
  payment_mode ENUM('cash','card','upi','wallet'),
  status ENUM('paid','refunded') DEFAULT 'paid',
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id),
  FOREIGN KEY (client_id) REFERENCES clients(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE bill_items (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  bill_id BIGINT,
  item_type ENUM('service','product','package'),
  item_id BIGINT,
  price DECIMAL(10,2),
  qty INT,
  gst_percent INT,
  FOREIGN KEY (bill_id) REFERENCES bills(id)
) ENGINE=InnoDB;

CREATE TABLE commissions (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  bill_item_id BIGINT,
  staff_id BIGINT,
  commission_amount DECIMAL(10,2),
  FOREIGN KEY (bill_item_id) REFERENCES bill_items(id),
  FOREIGN KEY (staff_id) REFERENCES staff(id)
) ENGINE=InnoDB;

CREATE TABLE products (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  name VARCHAR(150),
  brand VARCHAR(100),
  stock INT DEFAULT 0,
  cost_price DECIMAL(10,2),
  selling_price DECIMAL(10,2),
  gst_percent INT,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE stock_logs (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  product_id BIGINT,
  type ENUM('purchase','sale','damage','adjust'),
  qty INT,
  note TEXT,
  created_at TIMESTAMP NULL,
  FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB;

CREATE TABLE packages (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  name VARCHAR(150),
  price DECIMAL(10,2),
  duration INT,
  created_at TIMESTAMP NULL,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE package_items (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  package_id BIGINT,
  service_id BIGINT,
  qty INT,
  FOREIGN KEY (package_id) REFERENCES packages(id),
  FOREIGN KEY (service_id) REFERENCES services(id)
) ENGINE=InnoDB;

CREATE TABLE chats (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  user_id BIGINT,
  message TEXT,
  created_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id),
  FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE expenses (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  branch_id BIGINT,
  category VARCHAR(100),
  amount DECIMAL(10,2),
  note TEXT,
  created_at TIMESTAMP NULL,
  FOREIGN KEY (branch_id) REFERENCES branches(id)
) ENGINE=InnoDB;

CREATE TABLE password_resets (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(150),
  token VARCHAR(255),
  created_at TIMESTAMP NULL
) ENGINE=InnoDB;

INSERT INTO branches (name, address, phone, email, created_at)
VALUES
('Salon Harmony - Anna Nagar', 'Anna Nagar West, Chennai', '9876543210', 'annaharmony@salon.com', NOW()),
('Salon Harmony - T Nagar', 'T Nagar, Chennai', '9123456780', 'tnagarharmony@salon.com', NOW());

INSERT INTO users (branch_id, name, phone, email, password, role, status, created_at)
VALUES
(1, 'Admin Mano', '9000011111', 'admin@harmony.com', 'hashed_password_here', 'admin', 1, NOW()),
(1, 'Reception Priya', '9000011112', 'priya@harmony.com', 'hashed_password_here', 'reception', 1, NOW()),
(2, 'Staff Karthik', '9000011113', 'karthik@harmony.com', 'hashed_password_here', 'staff', 1, NOW());

INSERT INTO clients (branch_id, name, phone, email, gender, dob, created_at)
VALUES
(1, 'Suresh Kumar', '9500011122', 'suresh@gmail.com', 'male', '1990-05-10', NOW()),
(1, 'Divya R', '9500011133', 'divya@gmail.com', 'female', '1995-11-20', NOW()),
(2, 'Harish M', '9500011144', 'harish@gmail.com', 'male', '1988-02-12', NOW());

INSERT INTO services (branch_id, name, category, price, duration, gst_percent, created_at)
VALUES
(1, 'Hair Cut', 'Hair', 250, 20, 18, NOW()),
(1, 'Hair Coloring', 'Hair', 1200, 90, 18, NOW()),
(1, 'Clean Up', 'Skin', 600, 40, 18, NOW()),
(2, 'Pedicure', 'Nails', 800, 50, 18, NOW());

INSERT INTO staff (branch_id, name, phone, role, commission_type, commission_value, created_at)
VALUES
(1, 'Arun', '9000066661', 'Stylist', 'percent', 20, NOW()),
(1, 'Meena', '9000066662', 'Beautician', 'percent', 15, NOW()),
(2, 'Ravi', '9000066663', 'Therapist', 'fixed', 50, NOW());

INSERT INTO appointments (branch_id, client_id, date, time, status, verified_via, created_at)
VALUES
(1, 1, '2025-11-22', '10:00:00', 'confirmed', 'whatsapp', NOW()),
(1, 2, '2025-11-22', '11:30:00', 'pending', 'none', NOW()),
(2, 3, '2025-11-22', '15:00:00', 'confirmed', 'email', NOW());

INSERT INTO appointment_services (appointment_id, service_id, staff_id, price, qty)
VALUES
(1, 1, 1, 250, 1),
(1, 3, 2, 600, 1),
(2, 2, 1, 1200, 1),
(3, 4, 3, 800, 1);

INSERT INTO bills (bill_no, branch_id, client_id, user_id, subtotal, discount, gst_amount, total, payment_mode, status, created_at)
VALUES
('BILL-1001', 1, 1, 1, 850, 50, 144, 944, 'upi', 'paid', NOW()),
('BILL-1002', 1, 2, 2, 1200, 0, 216, 1416, 'card', 'paid', NOW()),
('BILL-2001', 2, 3, 3, 800, 0, 144, 944, 'cash', 'paid', NOW());

INSERT INTO bill_items (bill_id, item_type, item_id, price, qty, gst_percent)
VALUES
(1, 'service', 1, 250, 1, 18),
(1, 'service', 3, 600, 1, 18),
(2, 'service', 2, 1200, 1, 18),
(3, 'service', 4, 800, 1, 18);

INSERT INTO commissions (bill_item_id, staff_id, commission_amount)
VALUES
(1, 1, 50),
(2, 2, 90),
(3, 1, 240),
(4, 3, 50);

INSERT INTO products (branch_id, name, brand, stock, cost_price, selling_price, gst_percent, created_at)
VALUES
(1, 'Shampoo', 'Loreal', 20, 150, 250, 18, NOW()),
(1, 'Hair Serum', 'Schwarzkopf', 10, 300, 450, 18, NOW()),
(2, 'Face Pack', 'VLCC', 15, 180, 300, 18, NOW());

INSERT INTO stock_logs (product_id, type, qty, note, created_at)
VALUES
(1, 'purchase', 20, 'Initial Stock', NOW()),
(2, 'purchase', 10, 'Initial Stock', NOW()),
(3, 'purchase', 15, 'Initial Stock', NOW());

INSERT INTO packages (branch_id, name, price, duration, created_at)
VALUES
(1, 'Bridal Package', 5000, 180, NOW()),
(2, 'Groom Package', 3500, 150, NOW());

INSERT INTO package_items (package_id, service_id, qty)
VALUES
(1, 3, 1),
(1, 2, 1),
(2, 1, 1),
(2, 4, 1);

INSERT INTO chats (branch_id, user_id, message, created_at)
VALUES
(1, 1, 'Hello Team, Today''s appointments updated.', NOW()),
(1, 2, 'Ok sir, will handle walk-ins.', NOW()),
(2, 3, 'Inventory updated for new products.', NOW());

INSERT INTO expenses (branch_id, category, amount, note, created_at)
VALUES
(1, 'Electricity', 3500, 'October Bill', NOW()),
(1, 'Snacks', 800, 'Tea & Biscuits for staff', NOW()),
(2, 'Cleaning', 1200, 'Weekly cleaning service', NOW());

INSERT INTO password_resets (email, token, created_at)
VALUES
('admin@harmony.com', 'token12345', NOW());

SHOW TABLES;