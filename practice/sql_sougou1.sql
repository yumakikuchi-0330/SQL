CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE,
  created_at DATE DEFAULT (CURRENT_DATE),
  updated_at DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  price INT,
  stock INT,
  created_at DATE DEFAULT (CURRENT_DATE),
  updated_at DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  product_id INT,
  quantity INT,
  order_date DATE DEFAULT (CURRENT_DATE),
  created_at DATE DEFAULT (CURRENT_DATE),
  updated_at DATE DEFAULT (CURRENT_DATE),
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO users (name, email, created_at, updated_at) VALUES
('田中太郎', 'tanaka@example.com', CURRENT_DATE, CURRENT_DATE),
('佐藤花子', 'sato@example.com', CURRENT_DATE, CURRENT_DATE),
('山本次郎', 'yamamoto@example.com', CURRENT_DATE, CURRENT_DATE);

INSERT INTO products (name, price, stock, created_at, updated_at) VALUES
('ノートパソコン', 120000, 20, CURRENT_DATE, CURRENT_DATE),
('スマートフォン', 80000, 15, CURRENT_DATE, CURRENT_DATE),
('タブレット', 60000, 30, CURRENT_DATE, CURRENT_DATE);

INSERT INTO orders (user_id, product_id, quantity, order_date, created_at, updated_at) VALUES
(1, 1, 2, CURRENT_DATE, CURRENT_DATE, CURRENT_DATE),
(2, 2, 1, CURRENT_DATE, CURRENT_DATE, CURRENT_DATE),
(3, 3, 3, CURRENT_DATE, CURRENT_DATE, CURRENT_DATE);

SELECT * FROM users;
-- +----+--------------+----------------------+------------+------------+
-- | id | name         | email                | created_at | updated_at |
-- +----+--------------+----------------------+------------+------------+
-- |  1 | 田中太郎     | tanaka@example.com   | 2026-11-30 | 2026-11-30 |
-- |  2 | 佐藤花子     | sato@example.com     | 2026-11-30 | 2026-11-30 |
-- |  3 | 山本次郎     | yamamoto@example.com | 2026-11-30 | 2026-11-30 |
-- +----+--------------+----------------------+------------+------------+
-- 3 rows in set (0.00 sec)

SELECT * FROM products;
-- +----+-----------------------+--------+-------+------------+------------+
-- | id | name                  | price  | stock | created_at | updated_at |
-- +----+-----------------------+--------+-------+------------+------------+
-- |  1 | ノートパソコン        | 120000 |    20 | 2026-11-30 | 2026-11-30 |
-- |  2 | スマートフォン        |  80000 |    15 | 2026-11-30 | 2026-11-30 |
-- |  3 | タブレット            |  60000 |    30 | 2026-11-30 | 2026-11-30 |
-- +----+-----------------------+--------+-------+------------+------------+
-- 3 rows in set (0.00 sec)

SELECT * FROM orders;
-- +----+---------+------------+----------+------------+------------+------------+
-- | id | user_id | product_id | quantity | order_date | created_at | updated_at |
-- +----+---------+------------+----------+------------+------------+------------+
-- |  1 |       1 |          1 |        2 | 2026-11-30 | 2026-11-30 | 2026-11-30 |
-- |  2 |       2 |          2 |        1 | 2026-11-30 | 2026-11-30 | 2026-11-30 |
-- |  3 |       3 |          3 |        3 | 2026-11-30 | 2026-11-30 | 2026-11-30 |
-- +----+---------+------------+----------+------------+------------+------------+
-- 3 rows in set (0.00 sec)

-- すべての商品とその在庫を取得する。
SELECT name, stock FROM products;
-- +-----------------------+-------+
-- | name                  | stock |
-- +-----------------------+-------+
-- | ノートパソコン        |    20 |
-- | スマートフォン        |    15 |
-- | タブレット            |    30 |
-- +-----------------------+-------+
-- 3 rows in set (0.02 sec)

-- 注文履歴をユーザー名, 商品名, 購入数量の形式で取得する。
SELECT
  users.name AS user_name,
  products.name AS product_name,
  orders.quantity AS quantity
FROM orders
JOIN users ON orders.user_id = users.id
JOIN products ON orders.product_id = products.id;
-- +--------------+-----------------------+----------+
-- | user_name    | product_name          | quantity |
-- +--------------+-----------------------+----------+
-- | 田中太郎     | ノートパソコン        |        2 |
-- | 佐藤花子     | スマートフォン        |        1 |
-- | 山本次郎     | タブレット            |        3 |
-- +--------------+-----------------------+----------+
-- 3 rows in set (0.09 sec)

-- 在庫が不足している商品を取得する（在庫が10以下）
SELECT * FROM products
WHERE stock <= 10;
-- Empty set (0.01 sec)

-- 各商品の累計売上を計算して取得する。
SELECT
  products.name AS product_name,
  SUM(products.price * orders.quantity) AS total_sales
FROM orders
JOIN products ON orders.product_id = products.id
GROUP BY products.name;
-- +-----------------------+-------------+
-- | product_name          | total_sales |
-- +-----------------------+-------------+
-- | ノートパソコン        |      240000 |
-- | スマートフォン        |       80000 |
-- | タブレット            |      180000 |
-- +-----------------------+-------------+
-- 3 rows in set (0.07 sec)