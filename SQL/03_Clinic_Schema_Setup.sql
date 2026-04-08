CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- CLINICS
INSERT INTO clinics VALUES
('c1', 'ABC Clinic', 'Bangalore', 'Karnataka', 'India'),
('c2', 'XYZ Clinic', 'Mumbai', 'Maharashtra', 'India');

-- CUSTOMERS
INSERT INTO customer VALUES
('u1', 'John Doe', '9876543210'),
('u2', 'Jane Smith', '9123456780');

-- SALES
INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 2000, '2021-09-23 12:03:22', 'online'),
('o2', 'u2', 'c1', 3000, '2021-09-25 14:00:00', 'offline'),
('o3', 'u1', 'c2', 5000, '2021-10-10 11:00:00', 'online');

-- EXPENSES
INSERT INTO expenses VALUES
('e1', 'c1', 'Medicines', 500, '2021-09-23 07:36:48'),
('e2', 'c1', 'Equipment', 700, '2021-09-25 09:00:00'),
('e3', 'c2', 'Rent', 2000, '2021-10-01 10:00:00');