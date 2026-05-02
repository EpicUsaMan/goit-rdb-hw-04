# Task 4.2 - INNER JOIN vs LEFT/RIGHT JOIN

## Rule

When an `INNER JOIN` is replaced with a `LEFT JOIN` (or `RIGHT JOIN`), the resulting row count either stays the same or grows; it can never shrink. `LEFT JOIN` returns every row from the left-hand table and pads the right-hand columns with `NULL` whenever no matching row exists, whereas `INNER JOIN` discards those unmatched rows entirely.

## Observed numbers on the course Northwind dataset

| Query | Anchor table | Join type | Row count |
|---|---|---|---|
| Task 3 / 4.1 | `order_details` | all `INNER JOIN` | **518** |
| Task 4.2 (a) | `order_details` | `employees` and `shippers` switched to `LEFT JOIN` | **518** (unchanged) |
| Task 4.2 (b) | `customers` | every join switched to `LEFT JOIN` | **535** (delta = +17) |

## Why those numbers

- Variant (a) is unchanged because every `orders` row in the dataset has a non-null `employee_id` and `shipper_id` that point to existing parents, so `LEFT JOIN` finds a match for each row anyway.
- Variant (b) anchors on `customers`. The dataset contains 91 customers but only 74 of them placed any orders, leaving **17 customers with no `orders` row**. The `LEFT JOIN` keeps those 17 customers (with `NULL` on the right side) and the count grows from 518 to 535.

## General principle

`LEFT/RIGHT JOIN` row count `>=` `INNER JOIN` row count. They are equal when every preserved-side row has at least one match in the joined table, and they differ by exactly the number of orphan rows on the preserving side when some rows have no match.
