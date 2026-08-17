-- =========================================================
-- CUSTOMER CHURN ANALYSIS
-- =========================================================
-- 1. Total number of customers
SELECT
    COUNT(*) AS total_customers
FROM
    customers;

-- 2. Customer count by churn status
SELECT
    Churn,
    COUNT(*) AS customers
FROM
    customers
GROUP BY
    Churn;

-- 3. Overall churn rate
SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS churn_rate
FROM
    customers;

-- 4. Customer distribution by contract type
SELECT
    Contract,
    COUNT(*) AS total_customers
FROM customers
GROUP BY Contract
ORDER BY total_customers DESC;


-- 5. Churn rate by contract type
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY Contract
ORDER BY churn_rate DESC;

-- 6. Churn rate by tenure bucket

SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 6 THEN '0-6 months'
        WHEN tenure BETWEEN 7 AND 12 THEN '7-12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 months'
        WHEN tenure BETWEEN 49 AND 60 THEN '49-60 months'
        WHEN tenure BETWEEN 61 AND 72 THEN '61-72 months'
    END AS tenure_bucket,

    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS churned_customers,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS churn_rate

FROM customers

GROUP BY tenure_bucket

ORDER BY
    CASE
        WHEN tenure_bucket = '0-6 months' THEN 1
        WHEN tenure_bucket = '7-12 months' THEN 2
        WHEN tenure_bucket = '13-24 months' THEN 3
        WHEN tenure_bucket = '25-48 months' THEN 4
        WHEN tenure_bucket = '49-60 months' THEN 5
        WHEN tenure_bucket = '61-72 months' THEN 6
    END;

-- 7. Churn rate by payment method

SELECT
    PaymentMethod,

    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS churned_customers,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS churn_rate

FROM customers

GROUP BY PaymentMethod

ORDER BY churn_rate DESC;

-- 8. Average monthly charges: churned vs retained

SELECT
    Churn,

    COUNT(*) AS total_customers,

    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges

FROM customers

GROUP BY Churn;

-- 9. Churn rate by internet service

SELECT
    InternetService,

    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END
    ) AS churned_customers,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS churn_rate

FROM customers

GROUP BY InternetService

ORDER BY churn_rate DESC;

-- 11. High-value churned customers
-- Customers whose monthly charges are above
-- the overall customer average.

SELECT
    COUNT(*) AS high_value_churners,

    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,

    ROUND(SUM(MonthlyCharges), 2) AS monthly_revenue_lost

FROM customers

WHERE Churn = 'Yes'

  AND MonthlyCharges > (
      SELECT AVG(MonthlyCharges)
      FROM customers
  );