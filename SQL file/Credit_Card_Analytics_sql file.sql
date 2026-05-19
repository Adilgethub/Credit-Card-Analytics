SET datestyle = 'ISO, DMY';
ALTER DATABASE credit_card_db SET datestyle = 'ISO, DMY';
SELECT COUNT(*) FROM credit_card;
SELECT COUNT(*) FROM customer;
SELECT * FROM credit_card LIMIT 5;
SELECT * FROM customer LIMIT 5;
SELECT COUNT(*) FROM customer;
SELECT COUNT(*) FROM customer;
-- 1 weekly revenue Trend
SELECT 
    week_num,
    week_start_date,
    SUM(total_trans_amt::INT) AS weekly_revenue,
    SUM(interest_earned::DECIMAL) AS weekly_interest,
    COUNT(*) AS weekly_transactions
FROM credit_card
GROUP BY week_num, week_start_date
ORDER BY week_start_date;

-- 2 revenue by card caregory
SELECT 
    card_category,
    COUNT(*) AS total_transactions,
    SUM(total_trans_amt::INT) AS total_revenue,
    SUM(interest_earned::DECIMAL) AS total_interest,
    AVG(avg_utilization_ratio::DECIMAL) AS avg_utilization
FROM credit_card
GROUP BY card_category
ORDER BY total_revenue DESC;

-- 3 Customer Segmentation by Income
SELECT 
    CASE 
        WHEN income::INT < 35000 THEN 'Low Income'
        WHEN income::INT BETWEEN 35000 AND 70000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    COUNT(*) AS customer_count,
    AVG(c.total_trans_amt::INT) AS avg_transaction,
    SUM(c.total_trans_amt::INT) AS total_revenue
FROM customer cu
JOIN credit_card c ON cu.client_num = c.client_num
GROUP BY income_group
ORDER BY total_revenue DESC;

-- 4 Revenue by Job Type
SELECT 
    cu.customer_job,
    COUNT(DISTINCT cu.client_num) AS customers,
    SUM(c.total_trans_amt::INT) AS total_revenue,
    AVG(c.total_trans_amt::INT) AS avg_spend
FROM customer cu
JOIN credit_card c ON cu.client_num = c.client_num
GROUP BY cu.customer_job
ORDER BY total_revenue DESC;

-- 5 Delinquent Account Analysis

SELECT 
    card_category,
    COUNT(*) AS delinquent_count,
    SUM(total_trans_amt::INT) AS at_risk_revenue
FROM credit_card
WHERE delinquent_acc = '1'
GROUP BY card_category
ORDER BY at_risk_revenue DESC;

-- 6 Quarter wise Performance
SELECT 
    qtr,
    SUM(total_trans_amt::INT) AS quarterly_revenue,
    SUM(interest_earned::DECIMAL) AS quarterly_interest,
    COUNT(*) AS total_transactions,
    AVG(avg_utilization_ratio::DECIMAL) AS avg_utilization
FROM credit_card
GROUP BY qtr
ORDER BY qtr;

--7 Week on Week Revenue Change (Advanced)
WITH weekly AS (
    SELECT 
        week_num,
        SUM(total_trans_amt::INT) AS current_week_revenue
    FROM credit_card
    GROUP BY week_num
),
wow AS (
    SELECT 
        week_num,
        current_week_revenue,
        LAG(current_week_revenue) OVER (ORDER BY week_num) AS prev_week_revenue
    FROM weekly
)
SELECT 
    week_num,
    current_week_revenue,
    prev_week_revenue,
    ROUND(
        (current_week_revenue - prev_week_revenue) * 100.0 / prev_week_revenue, 2
    ) AS wow_change_pct
FROM wow
WHERE prev_week_revenue IS NOT NULL
ORDER BY week_num;