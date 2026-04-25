CREATE DATABASE BTTH;
USE BTTH;

CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
    cusomer_fullname VARCHAR(255) NOT NULL,
    customer_phone INT DEFAULT 0,
	customer_address VARCHAR(255) NOT NULL,
    customer_type VARCHAR(20) CHECK( customer_type  = 'VIP' OR customer_type = 'NORMAL')
);

CREATE TABLE products(
	product_id INT PRIMARY KEY,
	product_name VARCHAR(255) NOT NULL,
    product_category VARCHAR(255) NOT NULL,
    product_price DECIMAL(10,2) CHECK( product_price >= 0),
    product_stock INT CHECK( product_stock >= 0)
);

CREATE TABLE orders(
	order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20) CHECK ( order_status = 'completed' OR order_status = 'cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details(
	od_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity >= 0),
    total_price DECIMAL(10,2) CHECK (total_price>= 0 )
);

INSERT INTO customers VALUES
(1, 'Nguyen Van A', 912345678, 'Ha Noi', 'VIP'),
(2, 'Tran Thi B', 923456789, 'Hai Phong', 'NORMAL'),
(3, 'Le Van C', 934567891, 'Da Nang', 'VIP'),
(4, 'Pham Thi D', 945678912, 'Ha Noi', 'NORMAL'),
(5, 'Hoang Van E', 956789123, 'HCM', 'NORMAL'),
(6, 'Do Thi F', 967891234, 'Hue', 'NORMAL'),
(7, 'Bui Van G', 978912345, 'Can Tho', 'VIP');

INSERT INTO products VALUES
(1, 'iPhone 15', 'Electronics', 20000000, 10),
(2, 'Samsung TV', 'Electronics', 15000000, 5),
(3, 'Dell Laptop', 'Electronics', 25000000, 8),
(4, 'Office Chair', 'Furniture', 2000000, 15),
(5, 'Dining Table', 'Furniture', 5000000, 3),
(6, 'Bookshelf', 'Furniture', 3000000, 0), -- hết hàng
(7, 'T-shirt', 'Clothing', 300000, 50),
(8, 'Jeans', 'Clothing', 600000, 40),
(9, 'Jacket', 'Clothing', 1200000, 20),
(10, 'Sneakers', 'Clothing', 2000000, 25);

INSERT INTO orders VALUES
(1, 1, '2026-04-01', 'completed'),
(2, 2, '2026-04-02', 'completed'),
(3, 3, '2026-04-03', 'cancelled'),
(4, 4, '2026-04-04', 'completed'),
(5, 5, '2026-04-05', 'completed');

INSERT INTO order_details VALUES
(1, 1, 1, 2, 40000000),
(2, 1, 4, 1, 2000000),
(3, 1, 7, 3, 900000),
(4, 2, 2, 1, 15000000),
(5, 2, 5, 1, 5000000),
(6, 3, 3, 1, 25000000),
(7, 3, 8, 2, 1200000),
(8, 4, 9, 1, 1200000),
(9, 4, 10, 2, 4000000),
(10, 5, 1, 1, 20000000),
(11, 5, 7, 2, 600000),
(12, 5, 4, 1, 2000000);

UPDATE products
SET product_stock = product_stock - 5
WHERE product_id = 1;