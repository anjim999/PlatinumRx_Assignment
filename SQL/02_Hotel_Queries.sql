-- 1. For every user in the system, get the user_id and last booked room_no
SELECT u.user_id, b.room_no
FROM users u
JOIN bookings b ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(booking_date) 
    FROM bookings b2 
    WHERE b2.user_id = u.user_id
);

-- 2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT b.booking_id, SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01' AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;

-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT bc.bill_id, SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01' AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021
WITH MonthlyItemCounts AS (
    SELECT 
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month_year,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month_year, i.item_name
),
RankedItems AS (
    SELECT 
        month_year,
        item_name,
        total_quantity,
        RANK() OVER(PARTITION BY month_year ORDER BY total_quantity DESC) as rnk_desc,
        RANK() OVER(PARTITION BY month_year ORDER BY total_quantity ASC) as rnk_asc
    FROM MonthlyItemCounts
)
SELECT 
    month_year,
    MAX(CASE WHEN rnk_desc = 1 THEN item_name END) AS most_ordered_item,
    MAX(CASE WHEN rnk_asc = 1 THEN item_name END) AS least_ordered_item
FROM RankedItems
GROUP BY month_year;


-- 5. Find the customers with the second highest bill value of each month of year 2021
WITH MonthlyBills AS (
    SELECT 
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month_year,
        b.user_id,
        u.name,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill_value
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month_year, b.user_id, u.name, bc.bill_id
),
RankedBills AS (
    SELECT 
        month_year,
        user_id,
        name,
        total_bill_value,
        DENSE_RANK() OVER(PARTITION BY month_year ORDER BY total_bill_value DESC) as rnk
    FROM MonthlyBills
)
SELECT 
    month_year,
    user_id,
    name,
    total_bill_value
FROM RankedBills
WHERE rnk = 2;
