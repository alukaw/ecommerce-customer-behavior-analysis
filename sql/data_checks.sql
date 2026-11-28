-- Data quality checks for the customers table.
-- Run from the project root:
--   psql -d ecommerce -f sql/data_checks.sql

-- 1. Row count and missing values per column
SELECT
    COUNT(*)                               AS total_rows,
    COUNT(*) - COUNT(email)                AS missing_email,
    COUNT(*) - COUNT(address)              AS missing_address,
    COUNT(*) - COUNT(avatar)               AS missing_avatar,
    COUNT(*) - COUNT(time_on_app)          AS missing_time_on_app,
    COUNT(*) - COUNT(time_on_website)      AS missing_time_on_website,
    COUNT(*) - COUNT(length_of_membership) AS missing_membership,
    COUNT(*) - COUNT(yearly_amount_spent)  AS missing_spent
FROM customers;

-- 2. Duplicate customers (same email, ignoring letter case)
SELECT LOWER(email) AS email, COUNT(*) AS times_found
FROM customers
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;

-- 3. Hidden whitespace at the start or end of text values
SELECT COUNT(*) AS rows_with_extra_whitespace
FROM customers
WHERE email ~ '^\s|\s$'
   OR address ~ '^\s|\s$'
   OR avatar ~ '^\s|\s$';

-- 4. Impossible values: zero or negative numbers
SELECT COUNT(*) AS rows_with_non_positive_values
FROM customers
WHERE time_on_app <= 0
   OR time_on_website <= 0
   OR length_of_membership <= 0
   OR yearly_amount_spent <= 0;

-- 5. Distribution of numeric columns: min, quartiles, max, average
WITH long_format AS (
    SELECT 'time_on_app' AS metric, time_on_app AS value FROM customers
    UNION ALL
    SELECT 'time_on_website', time_on_website FROM customers
    UNION ALL
    SELECT 'length_of_membership', length_of_membership FROM customers
    UNION ALL
    SELECT 'yearly_amount_spent', yearly_amount_spent FROM customers
)
SELECT
    metric,
    MIN(value)                                                              AS min_value,
    ROUND(PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY value)::numeric, 2)  AS q1,
    ROUND(PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY value)::numeric, 2)  AS median,
    ROUND(PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY value)::numeric, 2)  AS q3,
    MAX(value)                                                              AS max_value,
    ROUND(AVG(value), 2)                                                    AS avg_value
FROM long_format
GROUP BY metric
ORDER BY metric;