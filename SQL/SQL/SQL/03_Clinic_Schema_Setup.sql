-- CLINIC MANAGEMENT SYSTEM - SCHEMA SETUP

CREATE TABLE clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT NOT NULL,
    city TEXT,
    state TEXT,
    country TEXT
);

CREATE TABLE customer (
    uid TEXT PRIMARY KEY,
    name TEXT,
    mobile TEXT
);

CREATE TABLE clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT NOT NULL,
    cid TEXT NOT NULL,
    amount DECIMAL(10, 2),
    datetime DATETIME,
    sales_channel TEXT,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT NOT NULL,
    description TEXT,
    amount DECIMAL(10, 2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- SAMPLE DATA

INSERT INTO clinics VALUES
('cnc-0100001', 'XYZ clinic', 'lorem', 'ipsum', 'dolor'),
('cnc-0100002', 'ABC clinic', 'city1', 'state1', 'country1'),
('cnc-0100003', 'DEF clinic', 'city2', 'state2', 'country2');

INSERT INTO customer VALUES
('bk-09f3e-95hj', 'Jon Doe', '9712345678'),
('cust-002', 'Jane Doe', '9787654321'),
('cust-003', 'Bob Smith', '9798765432');

INSERT INTO clinic_sales VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'cust-002', 'cnc-0100002', 15000, '2021-09-15 10:30:00', 'direct'),
('ord-00100-00102', 'cust-003', 'cnc-0100001', 30000, '2021-11-20 14:45:00', 'online'),
('ord-00100-00103', 'bk-09f3e-95hj', 'cnc-0100003', 20000, '2021-10-10 09:15:00', 'sodat'),
('ord-00100-00104', 'cust-002', 'cnc-0100001', 18500, '2021-11-05 16:20:00', 'direct');

INSERT INTO expenses VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'equipment maintenance', 2000, '2021-09-10 08:00:00'),
('exp-0100-00102', 'cnc-0100001', 'staff salary', 5000, '2021-10-05 10:00:00'),
('exp-0100-00103', 'cnc-0100003', 'utilities', 1500, '2021-11-01 09:00:00'),
('exp-0100-00104', 'cnc-0100001', 'medical supplies', 3000, '2021-11-15 14:00:00');
