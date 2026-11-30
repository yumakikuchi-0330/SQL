-- HAVING: グループ条件 各jobごとの社員数を取得し、社員数が2人以上のjobだけを表示してください。
SELECT job, COUNT(*)
FROM employee
GROUP BY job
HAVING COUNT(*) >= 2;
-- +-----------------+----------+
-- | job             | COUNT(*) |
-- +-----------------+----------+
-- | エンジニア      |        2 |
-- | 営業            |        2 |
-- +-----------------+----------+
-- 2 rows in set (0.17 sec)

-- INNER JOIN: テーブルの結合　employeeテーブルとdepartmentテーブルをdepartment_idで結合し、社員名と所属部署名を取得してください。
SELECT employee.name, department.department_name
FROM employee
INNER JOIN department ON employee.department_id = department.id;
--   +--------+-----------------+
-- | name   | department_name |
-- +--------+-----------------+
-- | 松田   | 経営管理部      |
-- | 山田   | 技術部          |
-- | 佐藤   | 技術部          |
-- | 鈴木   | 技術部          |
-- +--------+-----------------+
-- 4 rows in set (0.02 sec)

-- LEFT JOIN: 左結合　employeeテーブルのすべての社員と、その部署を左結合で取得してください。
SELECT employee.name, department.department_name
FROM employee
LEFT JOIN department ON employee.department_id = department.id;
-- +--------+-----------------+
-- | name   | department_name |
-- +--------+-----------------+
-- | 松田   | 経営管理部      |
-- | 山田   | 技術部          |
-- | 佐藤   | 技術部          |
-- | 鈴木   | 技術部          |
-- | 佐藤   | NULL            |
-- | 佐藤   | NULL            |
-- +--------+-----------------+
-- 6 rows in set (0.13 sec)

-- サブクエリ：条件の入れ子（月給が全社員の平均月給より高い社員を取得してください。
SELECT name, sal
FROM employee
WHERE sal > (SELECT AVG(sal) FROM employee);
-- +--------+---------+
-- | name   | sal     |
-- +--------+---------+
-- | 松田   | 1000000 |
-- | 山田   |  680000 |
-- +--------+---------+
-- 2 rows in set (0.19 sec)

-- OORDER BY と LIMIT：月給の高い順に3人
SELECT *
FROM employee
ORDER BY sal DESC
LIMIT 3;
-- +----+--------+-----+-----------------+---------+---------------+
-- | id | name   | age | job             | sal     | department_id |
-- +----+--------+-----+-----------------+---------+---------------+
-- |  1 | 松田   |  65 | 社長            | 1000000 |             1 |
-- |  2 | 山田   |  43 | 部長            |  680000 |             2 |
-- |  5 | 鈴木   |  35 | エンジニア      |  550000 |             2 |
-- +----+--------+-----+-----------------+---------+---------------+
-- 3 rows in set (0.01 sec)

-- ウィンドウ関数：sal の降順で行番号を付ける
SELECT
  ROW_NUMBER() OVER (ORDER BY sal DESC) AS row_num,
  name,
  sal
FROM employee;
-- +---------+--------+---------+
-- | row_num | name   | sal     |
-- +---------+--------+---------+
-- |       1 | 松田   | 1000000 |
-- |       2 | 山田   |  680000 |
-- |       3 | 鈴木   |  550000 |
-- |       4 | 佐藤   |  550000 |
-- |       5 | 佐藤   |  550000 |
-- |       6 | 佐藤   |  500000 |
-- +---------+--------+---------+
-- 6 rows in set (0.02 sec)

-- トランザクション：データ操作
START TRANSACTION;

UPDATE employee SET sal = sal - 50000 WHERE name = '山田';
UPDATE employee SET sal = sal + 50000 WHERE name = '鈴木';

SELECT name, sal FROM employee WHERE name IN('山田', '鈴木');

COMMIT;
-- +--------+--------+
-- | name   | sal    |
-- +--------+--------+
-- | 山田   | 630000 |
-- | 鈴木   | 600000 |
-- +--------+--------+
-- 2 rows in set (0.00 sec)

-- CASE文：条件にとる値の変更
SELECT name, sal,
  CASE
    WHEN sal >= 600000 THEN '高給'
    ELSE '普通'
  END AS salary_level
FROM employee;
-- +--------+---------+--------------+
-- | name   | sal     | salary_lavel |
-- +--------+---------+--------------+
-- | 松田   | 1000000 | 高給         |
-- | 山田   |  630000 | 高給         |
-- | 佐藤   |  500000 | 普通         |
-- | 鈴木   |  600000 | 高給         |
-- | 佐藤   |  550000 | 普通         |
-- | 佐藤   |  550000 | 普通         |
-- +--------+---------+--------------+
-- 6 rows in set (0.01 sec)

-- 複雑なサブクエリ：最大値の取得
SELECT e.name, e.sal, e.department_id
FROM employee e
WHERE e.sal = (
  SELECT MAX(e2.sal)
  FROM employee e2
  WHERE e2.department_id = e.department_id
);
-- +--------+---------+---------------+
-- | name   | sal     | department_id |
-- +--------+---------+---------------+
-- | 松田   | 1000000 |             1 |
-- | 山田   |  630000 |             2 |
-- +--------+---------+---------------+
-- 2 rows in set (0.04 sec)

-- FULL OUTER JOIN：全結合
SELECT e.name, d.department_name
FROM employee e
LEFT JOIN department d ON e.department_id = d.id

UNION ALL

SELECT e.name, d.department_name
FROM employee e
RIGHT JOIN department d ON e.department_id = d.id
WHERE e.id IS NULL;
-- +--------+-----------------+
-- | name   | department_name |
-- +--------+-----------------+
-- | 松田   | 経営管理部      |
-- | 山田   | 技術部          |
-- | 佐藤   | 技術部          |
-- | 鈴木   | 技術部          |
-- | 佐藤   | NULL            |
-- | 佐藤   | NULL            |
-- | NULL   | 営業部          |
-- +--------+-----------------+
-- 7 rows in set (0.05 sec)