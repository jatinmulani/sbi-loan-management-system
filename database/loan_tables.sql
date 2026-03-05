CREATE TABLE customers(
customer_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
aadhaar_number VARCHAR(12) UNIQUE,
phone VARCHAR(15),
address VARCHAR(200)
);

CREATE TABLE loan_types(
loan_type_id INT PRIMARY KEY AUTO_INCREMENT,
loan_name VARCHAR(50),
interest_rate DECIMAL(5,2)
);

CREATE TABLE loans(
loan_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
loan_type_id INT,
loan_amount DECIMAL(12,2),
interest_rate DECIMAL(5,2),
start_date DATE,
loan_status VARCHAR(20),

FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
FOREIGN KEY (loan_type_id) REFERENCES loan_types(loan_type_id)
);

CREATE TABLE payments(
payment_id INT PRIMARY KEY AUTO_INCREMENT,
loan_id INT,
payment_date DATE,
amount_paid DECIMAL(12,2),

FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);