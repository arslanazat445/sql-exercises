-- SQL exercises: SELECT, WHERE, ORDER BY, LIMIT
-- Database: PostgreSQL (pgvector) in Docker, tables users and products

-- 1. All admins
SELECT email, full_name
FROM users
WHERE role = 'admin';

-- 2. Affordable electronics (cheapest first)
SELECT name, price
FROM products
WHERE category = 'Electronics' AND price < 50
ORDER BY price ASC;

-- 3. 10 newest accounts
SELECT email, created_at
FROM users
ORDER BY created_at DESC
LIMIT 10;

-- 4. Keyboards only
SELECT name, category, price
FROM products
WHERE name LIKE '%Keyboard%'
ORDER BY name;

-- 5. Names starting with "A"
SELECT full_name, email
FROM users
WHERE full_name LIKE 'A%';

-- 6. Cheapest furniture
SELECT name, price
FROM products
WHERE category = 'Furniture'
ORDER BY price
LIMIT 5;

-- 7. Mid price range, most expensive first
SELECT name, category, price
FROM products
WHERE price BETWEEN 100 AND 200
ORDER BY price DESC
LIMIT 10;

-- 8. "Second page" of expensive products (ranks 6-10)
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 5 OFFSET 5;

-- 9. Conceptual question
-- In orders, the foreign key (user_id) will reference users.id.
-- id is the primary key of users: it is unique for every user and never
-- changes, unlike email, which a user can change.
