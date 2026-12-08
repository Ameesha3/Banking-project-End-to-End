-- =====================================================
-- PHASE 5: LOAN, DEPOSIT AND BALANCE ANALYSIS
-- =====================================================

-- Business problem:
-- How is the lending portfolio distributed, and how
-- does it compare with the deposit portfolio?

--  Loan-to-deposit portfolio comparison
SELECT
    ROUND(SUM(`Bank Loans`), 2) AS total_bank_loans,
    ROUND(SUM(`Bank Deposits`), 2) AS total_bank_deposits,
    ROUND(
        SUM(`Bank Loans`) / NULLIF(SUM(`Bank Deposits`), 0),
        4
    ) AS loan_to_deposit_ratio
FROM banking_clients;


--  Loan and deposit position by loyalty classification
SELECT
    `Loyalty Classification`,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Bank Loans`), 2) AS total_loans,
    ROUND(SUM(`Bank Deposits`), 2) AS total_deposits,
    ROUND(
        SUM(`Bank Loans`) / NULLIF(SUM(`Bank Deposits`), 0),
        4
    ) AS loan_to_deposit_ratio
FROM banking_clients
GROUP BY `Loyalty Classification`
ORDER BY total_loans DESC;


--  Customers with highest bank loans
SELECT
    Client_ID,
    Name,
    Occupation,
    `Estimated Income`,
    `Bank Loans`
FROM banking_clients
ORDER BY `Bank Loans` DESC
LIMIT 20;


--  Customers with highest bank deposits
SELECT
    Client_ID,
    Name,
    Occupation,
    `Estimated Income`,
    `Bank Deposits`
FROM banking_clients
ORDER BY `Bank Deposits` DESC
LIMIT 20;


--  Customers with highest credit card balances
SELECT
    Client_ID,
    Name,
    `Estimated Income`,
    `Credit Card Balance`
FROM banking_clients
ORDER BY `Credit Card Balance` DESC
LIMIT 20;


--  Business lending concentration by occupation
SELECT
    Occupation,
    COUNT(*) AS customers_with_business_lending,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending,
    ROUND(AVG(`Business Lending`), 2) AS average_business_lending
FROM banking_clients
WHERE `Business Lending` > 0
GROUP BY Occupation
ORDER BY total_business_lending DESC;


--  Financial balance comparison by age group
SELECT
    CASE
        WHEN Age < 18 THEN 'Below 18'
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        WHEN Age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Above 65'
    END AS age_group,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Bank Deposits`), 2) AS average_deposits,
    ROUND(AVG(`Bank Loans`), 2) AS average_loans,
    ROUND(AVG(`Credit Card Balance`), 2) AS average_credit_card_balance
FROM banking_clients
WHERE Age IS NOT NULL
GROUP BY age_group
ORDER BY MIN(Age);


-- =====================================================
-- PHASE 6: INCOME AND CUSTOMER VALUE SEGMENTATION
-- =====================================================

-- Business problem:
-- Which customer groups have higher estimated income
-- and larger banking relationships?

--  Estimated income bands
SELECT
    CASE
        WHEN `Estimated Income` < 25000 THEN 'Below 25K'
        WHEN `Estimated Income` < 50000 THEN '25K-49,999'
        WHEN `Estimated Income` < 75000 THEN '50K-74,999'
        WHEN `Estimated Income` < 100000 THEN '75K-99,999'
        ELSE '100K and above'
    END AS income_band,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Bank Deposits`), 2) AS average_deposits,
    ROUND(AVG(`Bank Loans`), 2) AS average_loans
FROM banking_clients
WHERE `Estimated Income` IS NOT NULL
GROUP BY income_band
ORDER BY MIN(`Estimated Income`);


--  Highest estimated income customers
SELECT
    Client_ID,
    Name,
    Age,
    Occupation,
    `Estimated Income`,
    `Loyalty Classification`,
    `Bank Deposits`,
    `Bank Loans`
FROM banking_clients
ORDER BY `Estimated Income` DESC
LIMIT 20;


--  Customers with high income but low deposits
SELECT
    Client_ID,
    Name,
    `Estimated Income`,
    `Bank Deposits`,
    `Loyalty Classification`
FROM banking_clients
WHERE `Estimated Income` >= (
    SELECT AVG(`Estimated Income`)
    FROM banking_clients
)
AND `Bank Deposits` < (
    SELECT AVG(`Bank Deposits`)
    FROM banking_clients
)
ORDER BY `Estimated Income` DESC;


--  Customer value ranking by combined financial relationship
SELECT
    Client_ID,
    Name,
    `Bank Deposits`,
    `Bank Loans`,
    `Business Lending`,
    (
        COALESCE(`Bank Deposits`, 0) +
        COALESCE(`Bank Loans`, 0) +
        COALESCE(`Business Lending`, 0)
    ) AS combined_financial_value
FROM banking_clients
ORDER BY combined_financial_value DESC
LIMIT 20;


-- =====================================================
-- PHASE 7: RISK PROFILE ANALYSIS
-- =====================================================

-- Business problem:
-- How are customers distributed across risk-weighting
-- levels, and what financial exposure is associated
-- with those levels?

--  Customer distribution by risk weighting
SELECT
    `Risk Weighting`,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Estimated Income`), 2) AS average_income,
    ROUND(AVG(`Bank Loans`), 2) AS average_loans,
    ROUND(AVG(`Bank Deposits`), 2) AS average_deposits
FROM banking_clients
GROUP BY `Risk Weighting`
ORDER BY `Risk Weighting`;


--  Total loan exposure by risk weighting
SELECT
    `Risk Weighting`,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Bank Loans`), 2) AS total_loan_exposure,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending,
    ROUND(AVG(`Credit Card Balance`), 2) AS average_credit_card_balance
FROM banking_clients
GROUP BY `Risk Weighting`
ORDER BY total_loan_exposure DESC;


--  Customers with highest risk weighting
SELECT
    Client_ID,
    Name,
    Age,
    Occupation,
    `Risk Weighting`,
    `Estimated Income`,
    `Bank Loans`,
    `Bank Deposits`
FROM banking_clients
ORDER BY `Risk Weighting` DESC
LIMIT 20;


--  Risk weighting by loyalty classification
SELECT
    `Loyalty Classification`,
    `Risk Weighting`,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Bank Loans`), 2) AS average_loans,
    ROUND(AVG(`Bank Deposits`), 2) AS average_deposits
FROM banking_clients
GROUP BY `Loyalty Classification`, `Risk Weighting`
ORDER BY `Loyalty Classification`, `Risk Weighting`;


-- =====================================================
-- PHASE 8: ADVANCED SQL - CTEs AND WINDOW FUNCTIONS
-- =====================================================

-- Business problem:
-- Identify high-value customers, customer concentration
-- and segment-level rankings.

--  Rank customers by bank deposits
SELECT
    Client_ID,
    Name,
    `Bank Deposits`,
    DENSE_RANK() OVER (
        ORDER BY `Bank Deposits` DESC
    ) AS deposit_rank
FROM banking_clients;


--  Rank customers by bank loans
SELECT
    Client_ID,
    Name,
    `Bank Loans`,
    DENSE_RANK() OVER (
        ORDER BY `Bank Loans` DESC
    ) AS loan_rank
FROM banking_clients;


--  Rank customers within each loyalty classification
SELECT
    Client_ID,
    Name,
    `Loyalty Classification`,
    `Bank Deposits`,
    DENSE_RANK() OVER (
        PARTITION BY `Loyalty Classification`
        ORDER BY `Bank Deposits` DESC
    ) AS rank_within_loyalty_group
FROM banking_clients;


-- Top 5 customers by deposits in each loyalty group
WITH ranked_customers AS (
    SELECT
        Client_ID,
        Name,
        `Loyalty Classification`,
        `Bank Deposits`,
        DENSE_RANK() OVER (
            PARTITION BY `Loyalty Classification`
            ORDER BY `Bank Deposits` DESC
        ) AS customer_rank
    FROM banking_clients
)
SELECT *
FROM ranked_customers
WHERE customer_rank <= 5
ORDER BY `Loyalty Classification`, customer_rank;


--  Customer contribution to total bank deposits
SELECT
    Client_ID,
    Name,
    `Bank Deposits`,
    ROUND(
        `Bank Deposits` * 100.0 /
        NULLIF(SUM(`Bank Deposits`) OVER (), 0),
        2
    ) AS deposit_contribution_pct
FROM banking_clients
ORDER BY `Bank Deposits` DESC;


--  Cumulative deposit contribution by customer
WITH customer_deposits AS (
    SELECT
        Client_ID,
        Name,
        `Bank Deposits`,
        SUM(`Bank Deposits`) OVER (
            ORDER BY `Bank Deposits` DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_deposits,
        SUM(`Bank Deposits`) OVER () AS total_deposits
    FROM banking_clients
)
SELECT
    Client_ID,
    Name,
    `Bank Deposits`,
    ROUND(cumulative_deposits, 2) AS cumulative_deposits,
    ROUND(
        cumulative_deposits * 100.0 /
        NULLIF(total_deposits, 0),
        2
    ) AS cumulative_deposit_pct
FROM customer_deposits
ORDER BY `Bank Deposits` DESC;


--  Customer ranking by combined financial value
WITH customer_value AS (
    SELECT
        Client_ID,
        Name,
        `Loyalty Classification`,
        COALESCE(`Bank Deposits`, 0) +
        COALESCE(`Bank Loans`, 0) +
        COALESCE(`Business Lending`, 0) AS combined_value
    FROM banking_clients
)
SELECT
    Client_ID,
    Name,
    `Loyalty Classification`,
    combined_value,
    DENSE_RANK() OVER (
        ORDER BY combined_value DESC
    ) AS value_rank
FROM customer_value;


-- =====================================================
-- PHASE 9: FINAL BUSINESS SUMMARY
-- =====================================================

--  One-row executive banking summary
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Client_ID) AS unique_clients,
    ROUND(AVG(Age), 2) AS average_customer_age,
    ROUND(AVG(`Estimated Income`), 2) AS average_estimated_income,
    ROUND(SUM(`Bank Deposits`), 2) AS total_deposits,
    ROUND(SUM(`Bank Loans`), 2) AS total_bank_loans,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending,
    ROUND(SUM(`Credit Card Balance`), 2) AS total_credit_card_balance,
    ROUND(
        SUM(`Bank Loans`) / NULLIF(SUM(`Bank Deposits`), 0),
        4
    ) AS loan_to_deposit_ratio
FROM banking_clients;


--  Customer segmentation summary
SELECT
    `Loyalty Classification`,
    COUNT(*) AS customer_count,
    ROUND(AVG(Age), 2) AS average_age,
    ROUND(AVG(`Estimated Income`), 2) AS average_income,
    ROUND(AVG(`Bank Deposits`), 2) AS average_deposits,
    ROUND(AVG(`Bank Loans`), 2) AS average_loans,
    ROUND(AVG(`Business Lending`), 2) AS average_business_lending
FROM banking_clients
GROUP BY `Loyalty Classification`
ORDER BY customer_count DESC;


--  Banking product portfolio summary by loyalty group
SELECT
    `Loyalty Classification`,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN `Bank Deposits` > 0 THEN 1 ELSE 0 END)
        AS deposit_customers,
    SUM(CASE WHEN `Bank Loans` > 0 THEN 1 ELSE 0 END)
        AS loan_customers,
    SUM(CASE WHEN `Business Lending` > 0 THEN 1 ELSE 0 END)
        AS business_lending_customers,
    SUM(CASE WHEN `Credit Card Balance` > 0 THEN 1 ELSE 0 END)
        AS credit_card_customers
FROM banking_clients
GROUP BY `Loyalty Classification`
ORDER BY total_customers DESC;

-- Risk weight Analysis :
SELECT
    `Risk Weighting` AS risk_weighting,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Bank Loans`), 2) AS total_bank_loans,
    ROUND(SUM(`Bank Deposits`), 2) AS total_bank_deposits,
    ROUND(AVG(`Estimated Income`), 2) AS avg_estimated_income,
    ROUND(
        SUM(`Bank Loans`) / NULLIF(SUM(`Bank Deposits`), 0),
        4
    ) AS loan_to_deposit_ratio
FROM banking_clients
GROUP BY `Risk Weighting`
ORDER BY `Risk Weighting`;
