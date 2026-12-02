CREATE DATABASE naijamart_db;

USE naijamart_db;

CREATE TABLE products (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT UNSIGNED NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_products_name (name)
);

INSERT INTO products (name, description, category, price, quantity) VALUES
    ('Honeywell Semolina', 'Premium-grade semolina, one-kilogram pack', 'Staples', 1350.00, 55),
    ('Ofada Rice', 'Locally grown Ofada rice, five-kilogram bag', 'Rice', 9800.00, 14),
    ('Coca-Cola Original', 'Pack of twelve 50cl PET bottles', 'Soft Drinks', 6900.00, 24),
    ('Nescafe Classic', 'Jar of instant coffee, 200 grams', 'Beverages', 8400.00, 9),
    ('King''s Vegetable Oil', 'Refined cooking oil, three-litre bottle', 'Cooking Oil', 7250.00, 38),
    ('Mouka Spring Mattress', 'Medium-firm six-inch spring mattress', 'Furniture', 125000.00, 5),
    ('Sunlight Detergent', 'Concentrated laundry detergent, two-kilogram pack', 'Cleaning', 5100.00, 32),
    ('NASCO Cornflakes', 'Crunchy cornflakes cereal, 500 grams', 'Breakfast', 3900.00, 42),
    ('Tera Gold Soap', 'Antibacterial bathing soap, set of four', 'Personal Care', 2800.00, 70),
    ('Milo Energy Drink', 'Chocolate malt beverage, 400 grams', 'Beverages', 4600.00, 18),
    ('Oraimo Power Bank', 'Portable power bank, 20,000 milliampere-hour', 'Electronics', 27500.00, 11),
    ('Chivita Active', 'Mixed-fruit juice, pack of ten 1 litre cartons', 'Soft Drinks', 12500.00, 20);


SELECT * FROM products;


SELECT name, price, quantity FROM products;


SELECT id, name, price, quantity FROM products WHERE category = 'Beverages';


SELECT name, category, price FROM products WHERE price > 5000;


SELECT name, quantity FROM products WHERE quantity < 10;


SELECT name, category, price, quantity FROM products ORDER BY name ASC;


SELECT name, price FROM products ORDER BY price DESC;


SELECT name, price FROM products ORDER BY price ASC LIMIT 5;


SELECT name, quantity FROM products ORDER BY quantity DESC LIMIT 3;


UPDATE products SET price = 11250.00 WHERE name = 'Ofada Rice';

SELECT name, price FROM products WHERE name = 'Ofada Rice';


UPDATE products SET quantity = 16 WHERE name = 'Mouka Spring Mattress';

SELECT name, quantity FROM products WHERE name = 'Mouka Spring Mattress';


UPDATE products SET category = 'Tea and Coffee' WHERE name = 'Nescafe Classic';

SELECT name, category FROM products WHERE name = 'Nescafe Classic';


DELETE FROM products WHERE id = 10;


SELECT id, name, category, price, quantity FROM products;
