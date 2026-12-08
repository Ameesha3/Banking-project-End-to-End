
-- =====================================================
-- PHASE 3: CUSTOMER FINANCIAL PROFILE
-- =====================================================

-- Business problem:
-- What is the overall financial profile of the bank's
-- customer portfolio?

--  Overall financial portfolio KPIs
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Client_ID) AS unique_clients,
    ROUND(SUM(`Estimated Income`), 2) AS total_estimated_income,
    ROUND(AVG(`Estimated Income`), 2) AS average_estimated_income,
    ROUND(SUM(`Credit Card Balance`), 2) AS total_credit_card_balance,
    ROUND(SUM(`Bank Loans`), 2) AS total_bank_loans,
    ROUND(SUM(`Bank Deposits`), 2) AS total_bank_deposits,
    ROUND(SUM(`Checking Accounts`), 2) AS total_checking_accounts,
    ROUND(SUM(`Saving Accounts`), 2) AS total_saving_accounts,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending
FROM banking_clients;


--  Average financial values per customer
SELECT
    ROUND(AVG(`Credit Card Balance`), 2) AS avg_credit_card_balance,
    ROUND(AVG(`Bank Loans`), 2) AS avg_bank_loans,
    ROUND(AVG(`Bank Deposits`), 2) AS avg_bank_deposits,
    ROUND(AVG(`Checking Accounts`), 2) AS avg_checking_accounts,
    ROUND(AVG(`Saving Accounts`), 2) AS avg_saving_accounts,
    ROUND(AVG(`Business Lending`), 2) AS avg_business_lending
FROM banking_clients;


-- Financial portfolio by loyalty classification
SELECT
    `Loyalty Classification`,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Bank Deposits`), 2) AS total_deposits,
    ROUND(SUM(`Bank Loans`), 2) AS total_loans,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending,
    ROUND(SUM(`Credit Card Balance`), 2) AS total_credit_card_balance
FROM banking_clients
GROUP BY `Loyalty Classification`
ORDER BY total_deposits DESC;


--  Financial portfolio by occupation
SELECT
    Occupation,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Estimated Income`), 2) AS total_estimated_income,
    ROUND(SUM(`Bank Deposits`), 2) AS total_deposits,
    ROUND(SUM(`Bank Loans`), 2) AS total_loans,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending
FROM banking_clients
GROUP BY Occupation
ORDER BY total_deposits DESC;


--  Financial portfolio by nationality
SELECT
    Nationality,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Bank Deposits`), 2) AS total_deposits,
    ROUND(SUM(`Bank Loans`), 2) AS total_loans,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending
FROM banking_clients
GROUP BY Nationality
ORDER BY total_deposits DESC;


--  Financial portfolio by location
SELECT
    `Location ID`,
    COUNT(*) AS total_customers,
    ROUND(SUM(`Bank Deposits`), 2) AS total_deposits,
    ROUND(SUM(`Bank Loans`), 2) AS total_loans,
    ROUND(SUM(`Business Lending`), 2) AS total_business_lending
FROM banking_clients
GROUP BY `Location ID`
ORDER BY total_deposits DESC;


 
-- PHASE 4: BANKING PRODUCT ANALYSIS
-- =====================================================

-- Business problem:
-- Which banking products are most widely used, and
-- where might cross-selling opportunities exist?

--  Product adoption summary
SELECT
    COUNT(*) AS total_customers,

    SUM(CASE WHEN `Credit Card Balance` > 0 THEN 1 ELSE 0 END)
        AS customers_with_credit_card_balance,

    SUM(CASE WHEN `Bank Loans` > 0 THEN 1 ELSE 0 END)
        AS customers_with_bank_loans,

    SUM(CASE WHEN `Bank Deposits` > 0 THEN 1 ELSE 0 END)
        AS customers_with_bank_deposits,

    SUM(CASE WHEN `Checking Accounts` > 0 THEN 1 ELSE 0 END)
        AS customers_with_checking_accounts,

    SUM(CASE WHEN `Saving Accounts` > 0 THEN 1 ELSE 0 END)
        AS customers_with_saving_accounts,

    SUM(CASE WHEN `Business Lending` > 0 THEN 1 ELSE 0 END)
        AS customers_with_business_lending
FROM banking_clients;


--  Product adoption percentage
SELECT
    ROUND(
        SUM(CASE WHEN `Credit Card Balance` > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS credit_card_adoption_pct,

    ROUND(
        SUM(CASE WHEN `Bank Loans` > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS bank_loan_adoption_pct,

    ROUND(
        SUM(CASE WHEN `Bank Deposits` > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS deposit_adoption_pct,

    ROUND(
        SUM(CASE WHEN `Checking Accounts` > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS checking_account_adoption_pct,

    ROUND(
        SUM(CASE WHEN `Saving Accounts` > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS saving_account_adoption_pct,

    ROUND(
        SUM(CASE WHEN `Business Lending` > 0 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS business_lending_adoption_pct
FROM banking_clients;


--  Number of banking products held by each customer
SELECT
    Client_ID,
    Name,
    (
        CASE WHEN `Credit Card Balance` > 0 THEN 1 ELSE 0 END +
        CASE WHEN `Bank Loans` > 0 THEN 1 ELSE 0 END +
        CASE WHEN `Bank Deposits` > 0 THEN 1 ELSE 0 END +
        CASE WHEN `Checking Accounts` > 0 THEN 1 ELSE 0 END +
        CASE WHEN `Saving Accounts` > 0 THEN 1 ELSE 0 END +
        CASE WHEN `Business Lending` > 0 THEN 1 ELSE 0 END
    ) AS products_held
FROM banking_clients
ORDER BY products_held DESC, Client_ID;


--  Customer count by number of products held
SELECT
    products_held,
    COUNT(*) AS total_customers
FROM (
    SELECT
        Client_ID,
        (
            CASE WHEN `Credit Card Balance` > 0 THEN 1 ELSE 0 END +
            CASE WHEN `Bank Loans` > 0 THEN 1 ELSE 0 END +
            CASE WHEN `Bank Deposits` > 0 THEN 1 ELSE 0 END +
            CASE WHEN `Checking Accounts` > 0 THEN 1 ELSE 0 END +
            CASE WHEN `Saving Accounts` > 0 THEN 1 ELSE 0 END +
            CASE WHEN `Business Lending` > 0 THEN 1 ELSE 0 END
        ) AS products_held
    FROM banking_clients
) AS product_summary
GROUP BY products_held
ORDER BY products_held;


--  Customers with deposits but no bank loans
SELECT
    Client_ID,
    Name,
    `Bank Deposits`,
    `Estimated Income`,
    `Loyalty Classification`
FROM banking_clients
WHERE `Bank Deposits` > 0
  AND (`Bank Loans` = 0 OR `Bank Loans` IS NULL)
ORDER BY `Bank Deposits` DESC;


--  Customers with loans but no deposits
SELECT
    Client_ID,
    Name,
    `Bank Loans`,
    `Estimated Income`,
    `Loyalty Classification`
FROM banking_clients
WHERE `Bank Loans` > 0
  AND (`Bank Deposits` = 0 OR `Bank Deposits` IS NULL)
ORDER BY `Bank Loans` DESC;


--  Customers with business lending
SELECT
    Client_ID,
    Name,
    Occupation,
    `Estimated Income`,
    `Business Lending`
FROM banking_clients
WHERE `Business Lending` > 0
ORDER BY `Business Lending` DESC
LIMIT 10;


