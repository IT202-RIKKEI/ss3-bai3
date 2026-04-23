USE dtb_ss3;

DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50) NOT NULL,
    last_purchase_date DATE,
    status VARCHAR(20),
    gender VARCHAR(10),
    date_of_birth DATE,
    points INT,
    address VARCHAR(255)
) ENGINE=INNODB DEFAULT CHARSET=utf8mb4;

INSERT INTO customers (full_name, email, city, last_purchase_date, status) 
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
('Hoàng An E', 'hea@gmail.com', 'TP HCM', '2025-03-01', 'Active');

SELECT full_name, email 
FROM customers
WHERE city = 'Hà Nội' 
AND last_purchase_date < DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)
AND email IS NOT NULL 
AND status = 'Active';