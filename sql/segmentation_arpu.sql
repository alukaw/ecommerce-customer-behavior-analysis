-- Customer segmentation, average spend and ARPU by segment.
-- Run from the project root:
--   psql -d ecommerce -P pager=off -f sql/segmentation_arpu.sql

-- 1. Segments by length of membership
--    Thresholds 3 and 4 years are close to Q1 (2.93) and Q3 (4.13) from data_checks.sql
WITH segmented AS (
    SELECT
        length_of_membership,
        yearly_amount_spent,
        CASE
            WHEN length_of_membership < 3 THEN 'New (< 3 years)'
            WHEN length_of_membership < 4 THEN 'Established (3-4 years)'
            ELSE 'Loyal (4+ years)'
        END AS membership_segment
    FROM customers
),
segment_totals AS (
    SELECT
        membership_segment,
        MIN(length_of_membership) AS min_years,
        MAX(length_of_membership) AS max_years,
        COUNT(*)                  AS customers,
        SUM(yearly_amount_spent)  AS revenue
    FROM segmented
    GROUP BY membership_segment
)
SELECT
    membership_segment,
    min_years,
    max_years,
    customers,
    ROUND(100.0 * customers / SUM(customers) OVER (), 1) AS customers_pct,
    revenue,
    ROUND(100.0 * revenue / SUM(revenue) OVER (), 1)     AS revenue_pct,
    ROUND(revenue / customers, 2)                        AS arpu,
    ROUND(revenue / customers
          / (SELECT AVG(yearly_amount_spent) FROM customers), 2) AS arpu_vs_overall
FROM segment_totals
ORDER BY min_years;

-- 2. App vs website: average yearly spend by usage quartile
--    Customers are split into 4 equal groups by time on app,
--    and separately into 4 equal groups by time on website.
WITH usage_groups AS (
    SELECT
        time_on_app,
        time_on_website,
        yearly_amount_spent,
        NTILE(4) OVER (ORDER BY time_on_app)     AS app_quartile,
        NTILE(4) OVER (ORDER BY time_on_website) AS website_quartile
    FROM customers
),
app AS (
    SELECT
        app_quartile                                   AS quartile,
        MIN(time_on_app) || ' - ' || MAX(time_on_app)  AS app_minutes,
        ROUND(AVG(yearly_amount_spent), 2)             AS avg_spend_app
    FROM usage_groups
    GROUP BY app_quartile
),
website AS (
    SELECT
        website_quartile                                       AS quartile,
        MIN(time_on_website) || ' - ' || MAX(time_on_website)  AS website_minutes,
        ROUND(AVG(yearly_amount_spent), 2)                     AS avg_spend_website
    FROM usage_groups
    GROUP BY website_quartile
)
SELECT
    CASE a.quartile
        WHEN 1 THEN 'Q1 (lowest 25%)'
        WHEN 2 THEN 'Q2'
        WHEN 3 THEN 'Q3'
        ELSE        'Q4 (highest 25%)'
    END AS usage_group,
    a.app_minutes,
    a.avg_spend_app,
    w.website_minutes,
    w.avg_spend_website
FROM app AS a
JOIN website AS w ON w.quartile = a.quartile
ORDER BY a.quartile;