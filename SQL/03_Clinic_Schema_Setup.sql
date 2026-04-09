CREATE DATABASE IF NOT EXISTS clinic_management;
USE clinic_management;

CREATE TABLE IF NOT EXISTS clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE IF NOT EXISTS expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ clinic', 'lorem', 'ipsum', 'dolor'),
('cnc-02', 'ABC clinic', 'lorem', 'ipsum', 'dolor'),
('cnc-03', 'DEF clinic', 'other_city', 'other_state', 'dolor');

INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXXX'),
('cus-02', 'Jane Smith', '98XXXXXXXX');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999.00, '2021-09-23 12:03:22', 'sodat'),
('ord-02', 'bk-09f3e-95hj', 'cnc-0100001', 15000.00, '2021-09-24 10:00:00', 'online'),
('ord-03', 'cus-02', 'cnc-02', 30000.00, '2021-09-25 10:00:00', 'sodat');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557.00, '2021-09-23 07:36:48'),
('exp-02', 'cnc-0100001', 'electric bill', 1000.00, '2021-09-24 07:36:48'),
('exp-03', 'cnc-02', 'rent', 5000.00, '2021-09-25 07:36:48');
