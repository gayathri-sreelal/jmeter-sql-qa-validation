-- ============================================================================
-- SQL Backend Data Validation Queries for QA Engineers
-- Covers data integrity, duplicates, reconciliation, and audit verification
-- ============================================================================

-- 1. Check for NULL or blank mandatory fields in user registrations
SELECT user_id, email, created_at
FROM users
WHERE email IS NULL
   OR TRIM(email) = ''
   OR full_name IS NULL;

-- 2. Detect duplicate active records (e.g., duplicate applications or emails)
SELECT email, COUNT(*) AS occurrence_count
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 3. Referential integrity: Find orphan order items without a valid parent order
SELECT oi.order_item_id, oi.order_id, oi.product_id
FROM order_items oi
LEFT JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- 4. Financial / Order total reconciliation: Header total vs sum of line items
SELECT o.order_id,
       o.total_amount AS recorded_total,
       COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS calculated_total,
       (o.total_amount - COALESCE(SUM(oi.quantity * oi.unit_price), 0)) AS variance
FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING ABS(o.total_amount - COALESCE(SUM(oi.quantity * oi.unit_price), 0)) > 0.01;

-- 5. Workflow state audit: Orders marked 'COMPLETED' without a successful payment record
SELECT o.order_id, o.status, o.updated_at
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id AND p.payment_status = 'SUCCESS'
WHERE o.status = 'COMPLETED'
  AND p.payment_id IS NULL;

-- 6. Boundary check: Records with invalid negative quantities or amounts
SELECT order_item_id, order_id, quantity, unit_price
FROM order_items
WHERE quantity <= 0 OR unit_price < 0;
