CREATE TABLE employees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  position VARCHAR(50),
  salary INT,
  created_at DATE DEFAULT (CURRENT_DATE),
  updated_at DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE projects (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  budget INT,
  created_at DATE DEFAULT (CURRENT_DATE),
  updated_at DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE assignments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT,
  project_id INT,
  hours INT,
  created_at DATE DEFAULT (CURRENT_DATE),
  updated_at DATE DEFAULT (CURRENT_DATE),
  FOREIGN KEY (employee_id) REFERENCES employees(id),
  FOREIGN KEY (project_id) REFERENCES projects(id)
);


INSERT INTO employees (name, position, salary, created_at, updated_at) VALUES
('山田太郎', 'マネージャー', 700000, CURRENT_DATE, CURRENT_DATE),
('佐藤花子', 'エンジニア', 500000, CURRENT_DATE, CURRENT_DATE),
('鈴木次郎', 'エンジニア', 500000, CURRENT_DATE, CURRENT_DATE);

INSERT INTO projects (name, budget, created_at, updated_at) VALUES
('新製品開発', 10000000, CURRENT_DATE, CURRENT_DATE),
('マーケティング戦略', 5000000, CURRENT_DATE, CURRENT_DATE);

INSERT INTO assignments (employee_id, project_id, hours, created_at, updated_at) VALUES
(1, 1, 100, CURRENT_DATE, CURRENT_DATE),
(2, 1, 150, CURRENT_DATE, CURRENT_DATE),
(3, 2, 200, CURRENT_DATE, CURRENT_DATE);

SELECT * FROM employees;
-- +----+--------------+--------------------+--------+------------+------------+
-- | id | name         | position           | salary | created_at | updated_at |
-- +----+--------------+--------------------+--------+------------+------------+
-- |  1 | 山田太郎     | マネージャー       | 700000 | 2026-11-30 | 2026-11-30 |
-- |  2 | 佐藤花子     | エンジニア         | 500000 | 2026-11-30 | 2026-11-30 |
-- |  3 | 鈴木次郎     | エンジニア         | 500000 | 2026-11-30 | 2026-11-30 |
-- +----+--------------+--------------------+--------+------------+------------+
-- 3 rows in set (0.02 sec)

SELECT * FROM projects;
-- +----+-----------------------------+----------+------------+------------+
-- | id | name                        | budget   | created_at | updated_at |
-- +----+-----------------------------+----------+------------+------------+
-- |  1 | 新製品開発                  | 10000000 | 2026-11-30 | 2026-11-30 |
-- |  2 | マーケティング戦略          |  5000000 | 2026-11-30 | 2026-11-30 |
-- +----+-----------------------------+----------+------------+------------+
-- 2 rows in set (0.01 sec)

 SELECT * FROM assignments;
-- +----+-------------+------------+-------+------------+------------+
-- | id | employee_id | project_id | hours | created_at | updated_at |
-- +----+-------------+------------+-------+------------+------------+
-- |  1 |           1 |          1 |   100 | 2026-11-30 | 2026-11-30 |
-- |  2 |           2 |          1 |   150 | 2026-11-30 | 2026-11-30 |
-- |  3 |           3 |          2 |   200 | 2026-11-30 | 2026-11-30 |
-- +----+-------------+------------+-------+------------+------------+
-- 3 rows in set (0.01 sec)

-- プロジェクトごとの割り当て時間の合計を取得する
SELECT
  projects.name AS project_name,
  SUM(assignments.hours) AS total_hours
FROM assignments
JOIN projects ON assignments.project_id = projects.id
GROUP BY projects.name;
-- +-----------------------------+-------------+
-- | project_name                | total_hours |
-- +-----------------------------+-------------+
-- | 新製品開発                  |         250 |
-- | マーケティング戦略          |         200 |
-- +-----------------------------+-------------+
-- 2 rows in set (0.18 sec)

-- 社員ごとの担当プロジェクト名と作業時間を取得する
SELECT
  employees.name AS employee_name,
  projects.name AS project_name,
  assignments.hours
FROM assignments
JOIN employees ON assignments.employee_id = employees.id
JOIN projects ON assignments.project_id = projects.id;
-- +---------------+-----------------------------+-------+
-- | employee_name | project_name                | hours |
-- +---------------+-----------------------------+-------+
-- | 山田太郎      | 新製品開発                  |   100 |
-- | 佐藤花子      | 新製品開発                  |   150 |
-- | 鈴木次郎      | マーケティング戦略          |   200 |
-- +---------------+-----------------------------+-------+
-- 3 rows in set (0.04 sec)

-- 作業時間が100時間以上の割り当てを取得する
SELECT * FROM assignments
WHERE hours >= 100;
-- +----+-------------+------------+-------+------------+------------+
-- | id | employee_id | project_id | hours | created_at | updated_at |
-- +----+-------------+------------+-------+------------+------------+
-- |  1 |           1 |          1 |   100 | 2026-11-30 | 2026-11-30 |
-- |  2 |           2 |          1 |   150 | 2026-11-30 | 2026-11-30 |
-- |  3 |           3 |          2 |   200 | 2026-11-30 | 2026-11-30 |
-- +----+-------------+------------+-------+------------+------------+
-- 3 rows in set (0.02 sec)

-- 各プロジェクトの予算に対する作業時間あたりのコストを計算して取得する
SELECT
  projects.name AS project_name,
  projects.budget / SUM(assignments.hours) AS cost_per_hour
FROM assignments
JOIN projects ON assignments.project_id = projects.id
GROUP BY projects.name, projects.budget;
-- +-----------------------------+---------------+
-- | project_name                | cost_per_hour |
-- +-----------------------------+---------------+
-- | 新製品開発                  |    40000.0000 |
-- | マーケティング戦略          |    25000.0000 |
-- +-----------------------------+---------------+
-- 2 rows in set (0.04 sec)