
CREATE DATABASE novamart;
USE novamart;

CREATE TABLE sales (
    order_id         VARCHAR(10)    PRIMARY KEY,
    order_date       DATE           NOT NULL,
    region           VARCHAR(20)    NOT NULL,
    state            VARCHAR(50)    NOT NULL,
    sales_rep        VARCHAR(50)    NOT NULL,
    product_category VARCHAR(50)    NOT NULL,
    product_name     VARCHAR(100)   NOT NULL,
    units_sold       INT            NOT NULL,
    unit_price       DECIMAL(10,2)  NOT NULL,
    discount_pct     INT            NOT NULL,
    revenue          DECIMAL(12,2)  NOT NULL,
    target_revenue   DECIMAL(12,2)  NOT NULL,
    returns          BOOLEAN     NOT NULL
);

SELECT * FROM sales;


-- Overall business summary including orders, revenue, targets, returns, and average order value.

SELECT
    COUNT(order_id)                          AS total_orders,
    SUM(units_sold)                          AS total_units_sold,
    ROUND(SUM(revenue), 2)                   AS total_revenue,
    ROUND(SUM(target_revenue), 2)            AS total_target,
    ROUND(SUM(revenue) - SUM(target_revenue), 2)
                                             AS revenue_gap,
    ROUND(
        (SUM(revenue) - SUM(target_revenue))
        / SUM(target_revenue) * 100, 2)      AS gap_pct,
    ROUND(AVG(revenue), 2)                   AS avg_order_value,
    SUM(returns)                             AS total_returns
FROM sales;




--  Orders and revenue by region 

SELECT
    region,
    COUNT(order_id)                          AS total_orders,
    ROUND(SUM(revenue), 2)                   AS total_revenue,
    ROUND(SUM(revenue) / SUM(SUM(revenue))
          OVER () * 100, 2)                  AS revenue_share_pct,
    ROUND(AVG(revenue), 2)                   AS avg_order_value
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;


-- Monthly revenue performance compared with targets.

SELECT
    YEAR(order_date)                         AS yr,
    LPAD(MONTH(order_date), 2, '0')          AS mth,
    MONTHNAME(order_date)                    AS month_name,
    COUNT(order_id)                          AS orders,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(target_revenue), 2)            AS target_revenue,
    ROUND(SUM(revenue) - SUM(target_revenue), 2)
                                             AS gap,
    ROUND(
        (SUM(revenue) - SUM(target_revenue))
        / SUM(target_revenue) * 100, 2)      AS gap_pct
FROM sales
GROUP BY yr, mth, month_name
ORDER BY yr, mth;


-- Quarter-wise revenue and target achievement summary.

SELECT
    CASE
        WHEN MONTH(order_date) BETWEEN 1 AND 3  THEN 'Q1 (Jan–Mar)'
        WHEN MONTH(order_date) BETWEEN 4 AND 6  THEN 'Q2 (Apr–Jun)'
        WHEN MONTH(order_date) BETWEEN 7 AND 9  THEN 'Q3 (Jul–Sep)'
    END                                      AS quarter,
    COUNT(order_id)                          AS total_orders,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(target_revenue), 2)            AS target_revenue,
    ROUND(SUM(revenue) - SUM(target_revenue), 2)
                                             AS gap,
    ROUND(
        (SUM(revenue) - SUM(target_revenue))
        / SUM(target_revenue) * 100, 2)      AS achievement_pct
FROM sales
GROUP BY quarter
ORDER BY MIN(order_date);


-- Regional performance based on revenue, target achievement, and returns.

SELECT
    region,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(target_revenue), 2)            AS target_revenue,
    ROUND(SUM(revenue) - SUM(target_revenue), 2)
                                             AS gap,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS achievement_pct,
    SUM(returns)                             AS total_returns
FROM sales
GROUP BY region
ORDER BY achievement_pct DESC;


-- Q3 regional performance analysis.

SELECT
    region,
    ROUND(SUM(revenue), 2)                   AS q3_actual,
    ROUND(SUM(target_revenue), 2)            AS q3_target,
    ROUND(SUM(revenue) - SUM(target_revenue), 2)
                                             AS q3_gap,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS q3_achievement_pct,
    SUM(returns)                             AS q3_returns
FROM sales
WHERE MONTH(order_date) IN (7, 8, 9)
GROUP BY region
ORDER BY q3_achievement_pct ASC;


-- Monthly revenue performance by region.

SELECT
    region,
    MONTHNAME(order_date)                    AS month_name,
    MONTH(order_date)                        AS month_num,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS achievement_pct
FROM sales
GROUP BY region, month_name, month_num
ORDER BY region, month_num;


-- Sales representative performance ranking for the full year.

SELECT
    sales_rep,
    region,
    COUNT(order_id)                          AS total_orders,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(target_revenue), 2)            AS target_revenue,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS achievement_pct,
    ROUND(AVG(discount_pct), 1)              AS avg_discount_used,
    SUM(returns)                             AS returns
FROM sales
GROUP BY sales_rep, region
ORDER BY achievement_pct ASC;


-- Sales representative performance during Q3.

SELECT
    sales_rep,
    region,
    ROUND(SUM(revenue), 2)                   AS q3_revenue,
    ROUND(SUM(target_revenue), 2)            AS q3_target,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS q3_achievement_pct,
    ROUND(AVG(discount_pct), 1)              AS avg_discount_q3,
    SUM(returns)                             AS q3_returns
FROM sales
WHERE MONTH(order_date) IN (7, 8, 9)
GROUP BY sales_rep, region
ORDER BY q3_achievement_pct ASC;


-- Product category performance overview.

SELECT
    product_category,
    COUNT(order_id)                          AS total_orders,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(target_revenue), 2)            AS target_revenue,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS achievement_pct,
    ROUND(AVG(discount_pct), 1)              AS avg_discount,
    SUM(returns)                             AS total_returns
FROM sales
GROUP BY product_category
ORDER BY actual_revenue DESC;


-- Quarterly revenue comparison across product categories.
 
SELECT
    product_category,
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 1 AND 3
               THEN revenue END), 2)         AS q1_revenue,
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 4 AND 6
               THEN revenue END), 2)         AS q2_revenue,
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 7 AND 9
               THEN revenue END), 2)         AS q3_revenue,
    ROUND(SUM(revenue), 2)                   AS total_revenue
FROM sales
GROUP BY product_category
ORDER BY total_revenue DESC;
 
 
-- Top revenue-generating products.
 
SELECT
    product_name,
    product_category,
    COUNT(order_id)                          AS total_orders,
    SUM(units_sold)                          AS total_units,
    ROUND(SUM(revenue), 2)                   AS total_revenue,
    ROUND(AVG(discount_pct), 1)              AS avg_discount
FROM sales
GROUP BY product_name, product_category
ORDER BY total_revenue DESC
LIMIT 10;
 
 
-- Revenue gap analysis by region and month.
 
SELECT
    region,
    MONTHNAME(order_date)                    AS month_name,
    MONTH(order_date)                        AS month_num,
    ROUND(SUM(revenue), 2)                   AS actual_revenue,
    ROUND(SUM(target_revenue), 2)            AS target_revenue,
    ROUND(SUM(revenue) - SUM(target_revenue), 2)
                                             AS monthly_gap,
    ROUND(
        SUM(SUM(revenue) - SUM(target_revenue))
        OVER (PARTITION BY region ORDER BY MONTH(order_date))
    , 2)                                     AS cumulative_gap
FROM sales
GROUP BY region, month_name, month_num
ORDER BY region, month_num;
 
 
-- Analyze the impact of discount levels on order revenue and sales volume.
 
SELECT
    region,
    discount_pct,
    COUNT(order_id)                          AS orders,
    ROUND(AVG(revenue), 2)                   AS avg_order_revenue,
    ROUND(AVG(units_sold), 1)                AS avg_units_per_order
FROM sales
GROUP BY region, discount_pct
ORDER BY region, discount_pct;
 
 
-- Analyze the impact of discount levels on order revenue and sales volume.
 
SELECT
    CASE
        WHEN MONTH(order_date) BETWEEN 1 AND 3  THEN 'Q1 (Jan–Mar)'
        WHEN MONTH(order_date) BETWEEN 4 AND 6  THEN 'Q2 (Apr–Jun)'
        WHEN MONTH(order_date) BETWEEN 7 AND 9  THEN 'Q3 (Jul–Sep)'
    END                                      AS quarter,
    COUNT(order_id)                          AS total_orders,
    SUM(returns)                             AS returned_orders,
    ROUND(SUM(returns) / COUNT(order_id) * 100, 2)
                                             AS return_rate_pct,
    ROUND(SUM(CASE WHEN returns = 1
               THEN revenue ELSE 0 END), 2)  AS returned_revenue
FROM sales
GROUP BY quarter
ORDER BY MIN(order_date);
 
 
-- Identify regions and product categories with the highest return rates.
 
SELECT
    region,
    product_category,
    COUNT(order_id)                          AS total_orders,
    SUM(returns)                             AS returned_orders,
    ROUND(SUM(returns) / COUNT(order_id) * 100, 2)
                                             AS return_rate_pct
FROM sales
GROUP BY region, product_category
ORDER BY return_rate_pct DESC
LIMIT 15;
 
 
-- Compare top-performing and underperforming sales representatives.
 
SELECT *
FROM (
    SELECT
        'Top Performer' AS rank_type,
        sales_rep,
        region,
        ROUND(SUM(revenue), 2) AS total_revenue,
        ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2) AS achievement_pct
    FROM sales
    GROUP BY sales_rep, region
    ORDER BY achievement_pct DESC
    LIMIT 5
) top5

UNION ALL

SELECT *
FROM (
    SELECT
        'Needs Attention' AS rank_type,
        sales_rep,
        region,
        ROUND(SUM(revenue), 2) AS total_revenue,
        ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2) AS achievement_pct
    FROM sales
    GROUP BY sales_rep, region
    ORDER BY achievement_pct ASC
    LIMIT 5
) bottom5;
 
 
-- Executive summary of revenue, target achievement, quarterly performance, and returns.
 
SELECT
    ROUND(SUM(revenue), 2)                   AS jan_sep_total_revenue,
    ROUND(SUM(target_revenue), 2)            AS jan_sep_total_target,
    ROUND(SUM(revenue) / SUM(target_revenue) * 100, 2)
                                             AS overall_achievement_pct,
 
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 1 AND 3
               THEN revenue END), 2)         AS q1_revenue,
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 4 AND 6
               THEN revenue END), 2)         AS q2_revenue,
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 7 AND 9
               THEN revenue END), 2)         AS q3_revenue,
 
    ROUND(SUM(CASE WHEN MONTH(order_date) BETWEEN 7 AND 9
               THEN revenue END)
          / SUM(CASE WHEN MONTH(order_date) BETWEEN 7 AND 9
               THEN target_revenue END) * 100, 2)
                                             AS q3_achievement_pct,
 
    SUM(returns)                             AS total_returns,
    ROUND(SUM(returns) / COUNT(order_id) * 100, 2)
                                             AS overall_return_rate_pct
FROM sales;