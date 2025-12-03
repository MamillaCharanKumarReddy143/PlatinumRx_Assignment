-- CLINIC MANAGEMENT SYSTEM - QUERY SOLUTIONS

-- Q1: Revenue from each sales channel in 2021
SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE datetime >= '2021-01-01' AND datetime < '2022-01-01'
GROUP BY sales_channel;

-- Q2: Top 10 most valuable customers in 2021
SELECT
    cs.uid,
    SUM(cs.amount) AS total_revenue
FROM clinic_sales cs
WHERE cs.datetime >= '2021-01-01' AND cs.datetime < '2022-01-01'
GROUP BY cs.uid
ORDER BY total_revenue DESC
LIMIT 10;

-- Q3: Month-wise revenue, expense, profit, status for 2021
WITH revenue_month AS (
    SELECT
        DATE(datetime, 'start of month') AS month_start,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE datetime >= '2021-01-01' AND datetime < '2022-01-01'
    GROUP BY month_start
),
expense_month AS (
    SELECT
        DATE(datetime, 'start of month') AS month_start,
        SUM(amount) AS expense
    FROM expenses
    WHERE datetime >= '2021-01-01' AND datetime < '2022-01-01'
    GROUP BY month_start
)
SELECT
    COALESCE(r.month_start, e.month_start) AS month_start,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
    CASE WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) > 0 THEN 'profitable' ELSE 'not-profitable' END AS status
FROM revenue_month r
FULL OUTER JOIN expense_month e ON r.month_start = e.month_start
ORDER BY month_start;

-- Q4: Most profitable clinic per city in September 2021
WITH clinic_profit AS (
    SELECT
        c.city,
        c.cid,
        DATE(cs.datetime, 'start of month') AS month_start,
        SUM(cs.amount) AS revenue
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    WHERE cs.datetime >= '2021-09-01' AND cs.datetime < '2021-10-01'
    GROUP BY c.city, c.cid, month_start
),
clinic_expense AS (
    SELECT
        c.city,
        e.cid,
        DATE(e.datetime, 'start of month') AS month_start,
        SUM(e.amount
