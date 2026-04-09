-- 1. Find the revenue we got from each sales channel in a given year
-- Assuming given year is 2021
SELECT 
    sales_channel, 
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2. Find top 10 the most valuable customers for a given year
SELECT 
    uid, 
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Find month wise revenue, expense, profit, status (profitable / not-profitable) for a given year
WITH MonthlyRevenue AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month_year, 
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY month_year
),
MonthlyExpense AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month_year, 
        SUM(amount) AS total_expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY month_year
)
SELECT 
    COALESCE(r.month_year, e.month_year) AS month_year,
    COALESCE(r.total_revenue, 0) AS revenue,
    COALESCE(e.total_expense, 0) AS expense,
    (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) AS profit,
    CASE 
        WHEN (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM MonthlyRevenue r
LEFT JOIN MonthlyExpense e ON r.month_year = e.month_year
UNION
SELECT 
    COALESCE(r.month_year, e.month_year) AS month_year,
    COALESCE(r.total_revenue, 0) AS revenue,
    COALESCE(e.total_expense, 0) AS expense,
    (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) AS profit,
    CASE 
        WHEN (COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0)) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM MonthlyRevenue r
RIGHT JOIN MonthlyExpense e ON r.month_year = e.month_year;

-- 4. For each city find the most profitable clinic for a given month
-- Given month 2021-09
WITH ClinicProfits AS (
    SELECT 
        c.city,
        c.cid,
        c.clinic_name,
        COALESCE(SUM(s.amount), 0) - COALESCE((SELECT SUM(amount) FROM expenses e WHERE e.cid = c.cid AND DATE_FORMAT(e.datetime, '%Y-%m') = '2021-09'), 0) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales s ON c.cid = s.cid AND DATE_FORMAT(s.datetime, '%Y-%m') = '2021-09'
    GROUP BY c.city, c.cid, c.clinic_name
),
RankedProfits AS (
    SELECT 
        city,
        cid,
        clinic_name,
        profit,
        RANK() OVER(PARTITION BY city ORDER BY profit DESC) as rnk
    FROM ClinicProfits
)
SELECT 
    city, 
    cid, 
    clinic_name, 
    profit
FROM RankedProfits
WHERE rnk = 1;

-- 5. For each state find the second least profitable clinic for a given month
WITH ClinicProfits AS (
    SELECT 
        c.state,
        c.cid,
        c.clinic_name,
        COALESCE(SUM(s.amount), 0) - COALESCE((SELECT SUM(amount) FROM expenses e WHERE e.cid = c.cid AND DATE_FORMAT(e.datetime, '%Y-%m') = '2021-09'), 0) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales s ON c.cid = s.cid AND DATE_FORMAT(s.datetime, '%Y-%m') = '2021-09'
    GROUP BY c.state, c.cid, c.clinic_name
),
RankedProfits AS (
    SELECT 
        state,
        cid,
        clinic_name,
        profit,
        DENSE_RANK() OVER(PARTITION BY state ORDER BY profit ASC) as rnk
    FROM ClinicProfits
)
SELECT 
    state, 
    cid, 
    clinic_name, 
    profit
FROM RankedProfits
WHERE rnk = 2;
