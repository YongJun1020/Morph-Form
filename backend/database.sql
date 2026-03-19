
CREATE DATABASE IF NOT EXISTS morph_digital;
USE morph_digital;

CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    amount DECIMAL(15, 2) NOT NULL,
    currency VARCHAR(3) NOT NULL,
    date DATE NOT NULL,
    description TEXT,
    created_at DATETIME NOT NULL
);
