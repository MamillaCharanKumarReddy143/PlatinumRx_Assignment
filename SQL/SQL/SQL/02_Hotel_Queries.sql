-- HOTEL MANAGEMENT SYSTEM - QUERY SOLUTIONS

-- Q1: Last booked room per user
SELECT user_id, room_no
FROM (
    SELECT
        b.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (PARTITION BY b.user_id ORDER BY b.booking_date DESC) AS rn
    FROM bookings b
) t
WHERE rn = 1;

-- Q2: Booking ID and total billing amount for November 2021
SELECT
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE b.booking_date >= '2021-11-01' AND b.booking_date < '2021-12-01'
GROUP BY bc.booking_id;

-- Q3: Bill ID and amount for October 2021 with amount > 1000
SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- Q4: Most and least ordered items per month in 2021
WITH monthly_item_qty AS (
    SELECT
        DATE(bc.bill_date, 'start of month') AS month_start,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
    GROUP BY month_start, bc.item_id
),
ranked AS (
    SELECT
        m.*,
        RANK() OVER (PARTITION BY month_start ORDER BY total_qty DESC) AS rnk_desc,
        RANK() OVER (PARTITION BY month_start ORDER BY total_qty ASC) AS rnk_asc
    FROM monthly_item_qty m
)
SELECT
    month_start,
    item_id,
    CASE WHEN rnk_desc = 1 THEN 'Most ordered' WHEN rnk_asc = 1 THEN 'Least ordered' END AS item_rank_type,
    total_qty
FROM ranked
WHERE rnk_desc = 1 OR rnk_asc = 1
ORDER BY month_start, item_rank_type;

-- Q5: Customers with second highest bill value per month in 2021
WITH bill_amounts AS (
    SELECT
        DATE(bc.bill_date, 'start of month') AS month_start,
        bc.bill_id,
        b.user_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings b ON bc.booking_id = b.booking_id
    WHERE bc.bill_date >= '2021-01-01' AND bc.bill_date < '2022-01-01'
    GROUP BY month_start, bc.bill_id, b.user_id
),
ranked AS (
    SELECT
        ba.*,
        RANK() OVER (PARTITION BY month_start ORDER BY bill_amount DESC) AS bill_rank
    FROM bill_amounts ba
)
SELECT
    month_start,
    user_id,
    bill_id,
    bill_amount
FROM ranked
WHERE bill_rank = 2
ORDER BY month_start, bill_amount DESC;
