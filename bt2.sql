CREATE DATABASE course_payments;
USE course_payments;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

INSERT INTO students (student_name) VALUES
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Thi D');

INSERT INTO payments (student_id, amount) VALUES
(1, 4000000),
(1, 3500000),
(1, 4500000),

(2, 2000000),
(2, 1500000),

(3, 7000000),
(3, 5000000),

(4, 1000000);

SELECT SUM(total_spent)
FROM (
    SELECT student_id,
           SUM(amount) AS total_spent
    FROM payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) as vip;