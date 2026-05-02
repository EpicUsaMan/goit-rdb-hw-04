-- =====================================================================
-- goit-rdb-hw-04
-- Part 3 + Part 4: Multi-join queries against the Topic 3 dataset
-- (order_details, orders, customers, products, categories,
--  employees, shippers, suppliers)
-- =====================================================================
USE northwind;

-- ---------------------------------------------------------------------
-- Task 3: Combine all eight tables with INNER JOIN
-- ---------------------------------------------------------------------
SELECT *
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id;

-- ---------------------------------------------------------------------
-- Task 4.1: Count of returned rows
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS row_count
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id;

-- ---------------------------------------------------------------------
-- Task 4.2 (a): Replace two INNER JOINs with LEFT JOIN (employees and
-- shippers). With the course Northwind dataset every order has a valid
-- employee_id and shipper_id, so this variant returns the same 518 rows
-- as the INNER JOIN above.
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS row_count_left_emp_shipper
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
LEFT  JOIN employees  e   ON o.employee_id  = e.employee_id
LEFT  JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id;

-- ---------------------------------------------------------------------
-- Task 4.2 (b): Anchor on customers and LEFT JOIN the remaining tables.
-- This preserves the 17 customers that have no orders. Result rises
-- from 518 (INNER) to 535 (LEFT) - a clear demonstration of the
-- INNER -> LEFT row-count effect.
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS row_count_left_from_customers
FROM customers     c
LEFT JOIN orders        o   ON c.id            = o.customer_id
LEFT JOIN order_details od  ON o.id            = od.order_id
LEFT JOIN products      p   ON od.product_id   = p.id
LEFT JOIN categories    cat ON p.category_id   = cat.id
LEFT JOIN employees     e   ON o.employee_id   = e.employee_id
LEFT JOIN shippers      sh  ON o.shipper_id    = sh.id
LEFT JOIN suppliers     su  ON p.supplier_id   = su.id;

/*
 Task 4.2 - Discussion:
 INNER JOIN drops rows whose join key has no match on the other side,
 while LEFT/RIGHT JOIN preserves every row from the preserving side
 and fills the missing side with NULL. So the row count after an
 INNER -> LEFT swap is always >= the INNER count, never less.

 Whether it actually grows depends on the data:
   - Variant (a) keeps order_details as the anchor and LEFT-joins
     employees and shippers. Every order in the course dataset has
     a valid employee_id and shipper_id, so the count stays at 518.
   - Variant (b) anchors the chain on customers and LEFT-joins
     everything from orders onward. 17 customers have no orders, so
     they survive the LEFT JOIN with NULLs on the right and the
     count grows from 518 to 535 (delta = 17).

 General rule: a LEFT JOIN row count differs from the INNER count
 only when the preserving side has rows whose FK has no matching
 parent (or no children) in the joined table.
*/

-- ---------------------------------------------------------------------
-- Task 4.3: Filter by employee_id (3, 10]
-- ---------------------------------------------------------------------
SELECT *
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id
WHERE o.employee_id > 3
  AND o.employee_id <= 10;

-- ---------------------------------------------------------------------
-- Task 4.4: Group by category name
-- ---------------------------------------------------------------------
SELECT
    cat.name              AS category_name,
    COUNT(*)              AS rows_in_group,
    AVG(od.quantity)      AS avg_quantity
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id
WHERE o.employee_id > 3
  AND o.employee_id <= 10
GROUP BY cat.name;

-- ---------------------------------------------------------------------
-- Task 4.5: HAVING avg_quantity > 21
-- ---------------------------------------------------------------------
SELECT
    cat.name              AS category_name,
    COUNT(*)              AS rows_in_group,
    AVG(od.quantity)      AS avg_quantity
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id
WHERE o.employee_id > 3
  AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21;

-- ---------------------------------------------------------------------
-- Task 4.6: ORDER BY rows_in_group DESC
-- ---------------------------------------------------------------------
SELECT
    cat.name              AS category_name,
    COUNT(*)              AS rows_in_group,
    AVG(od.quantity)      AS avg_quantity
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id
WHERE o.employee_id > 3
  AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC;

-- ---------------------------------------------------------------------
-- Task 4.7: LIMIT 4 OFFSET 1 (skip first row, take next four)
-- ---------------------------------------------------------------------
SELECT
    cat.name              AS category_name,
    COUNT(*)              AS rows_in_group,
    AVG(od.quantity)      AS avg_quantity
FROM order_details od
INNER JOIN orders     o   ON od.order_id    = o.id
INNER JOIN customers  c   ON o.customer_id  = c.id
INNER JOIN products   p   ON od.product_id  = p.id
INNER JOIN categories cat ON p.category_id  = cat.id
INNER JOIN employees  e   ON o.employee_id  = e.employee_id
INNER JOIN shippers   sh  ON o.shipper_id   = sh.id
INNER JOIN suppliers  su  ON p.supplier_id  = su.id
WHERE o.employee_id > 3
  AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 4 OFFSET 1;
