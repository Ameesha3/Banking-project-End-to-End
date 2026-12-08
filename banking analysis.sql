DROP DATABASE IF EXISTS banking_analysis;
CREATE DATABASE banking_analysis;
USE banking_analysis;

-- ============================================
-- 1. Gender table
-- Source file: clients.csv
-- ============================================

CREATE TABLE genders (
    gender_id TINYINT PRIMARY KEY,
    gender VARCHAR(10) NOT NULL
);
-- ============================================
-- 2. Banking relationships table
-- Source file: banking-realtionships.csv
-- ============================================

CREATE TABLE banking_relationships (
    br_id TINYINT PRIMARY KEY,
    banking_relationship VARCHAR(50) NOT NULL
);
-- ============================================
-- 3. Investment advisors table
-- Source file: investment-advisiors.csv
-- ============================================

CREATE TABLE investment_advisors (
    ia_id SMALLINT PRIMARY KEY,
    investment_advisor VARCHAR(100) NOT NULL
);
-- ============================================
-- 4. Main banking clients table
-- Source file: banking-clients.csv
-- ============================================

CREATE TABLE banking_clients (
    client_id VARCHAR(20) PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    age TINYINT,
    location_id INT,
    joined_bank DATE,
    banking_contact VARCHAR(100),
    nationality VARCHAR(50),
    occupation VARCHAR(100),
    fee_structure VARCHAR(20),
    loyalty_classification VARCHAR(20),

    estimated_income DECIMAL(15,2),
    superannuation_savings DECIMAL(15,2),
    amount_of_credit_cards TINYINT,
    credit_card_balance DECIMAL(15,2),
    bank_loans DECIMAL(15,2),
    bank_deposits DECIMAL(15,2),
    checking_accounts DECIMAL(15,2),
    saving_accounts DECIMAL(15,2),
    foreign_currency_account DECIMAL(15,2),
    business_lending DECIMAL(15,2),

    properties_owned TINYINT,
    risk_weighting TINYINT,

    br_id TINYINT,
    gender_id TINYINT,
    ia_id SMALLINT,

    CONSTRAINT fk_client_banking_relationship
        FOREIGN KEY (br_id)
        REFERENCES banking_relationships(br_id),

    CONSTRAINT fk_client_gender
        FOREIGN KEY (gender_id)
        REFERENCES genders(gender_id),

    CONSTRAINT fk_client_investment_advisor
        FOREIGN KEY (ia_id)
        REFERENCES investment_advisors(ia_id)
);
use banking_analysis;
SELECT * FROM genders;
select * from banking_relationships;
select * from investment_advisors;
SELECT COUNT(*)
FROM `banking-clients`;
SHOW TABLES;
SELECT COUNT(*) FROM banking_clients;
DROP TABLE banking_clients;
RENAME TABLE `banking-clients`
TO banking_clients;
SELECT COUNT(*) FROM banking_clients;
SELECT 'banking_clients' AS table_name, COUNT(*) AS total_records
FROM banking_clients

UNION ALL

SELECT 'banking_relationships', COUNT(*)
FROM banking_relationships

UNION ALL

SELECT 'genders', COUNT(*)
FROM genders

UNION ALL

SELECT 'investment_advisors', COUNT(*)
FROM investment_advisors;
DESCRIBE banking_relationships;
DESCRIBE genders;
DESCRIBE investment_advisors;
DESCRIBE banking_clients;
SELECT
    ORDINAL_POSITION,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'banking_analysis'
  AND TABLE_NAME = 'banking_clients'
ORDER BY ORDINAL_POSITION;
SELECT
    COLUMN_NAME,
    HEX(COLUMN_NAME) AS column_encoding
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'banking_analysis'
  AND TABLE_NAME = 'banking_clients'
  AND ORDINAL_POSITION = 1;
  ALTER TABLE banking_clients
RENAME COLUMN `ï»¿Client ID` TO Client_ID;
DESCRIBE banking_clients;
SELECT
    Client_ID,
    COUNT(*) AS record_count
FROM banking_clients
GROUP BY Client_ID
HAVING COUNT(*) > 1
ORDER BY record_count DESC;
SELECT *
FROM banking_clients
WHERE Client_ID IN (
    SELECT Client_ID
    FROM banking_clients
    GROUP BY Client_ID
    HAVING COUNT(*) > 1
)
ORDER BY Client_ID;

SELECT
    Client_ID,
    COUNT(*) AS total_records,
    COUNT(DISTINCT Name) AS different_names,
    COUNT(DISTINCT Age) AS different_ages,
    COUNT(DISTINCT `Location ID`) AS different_locations,
    COUNT(DISTINCT `Joined Bank`) AS different_join_dates,
    COUNT(DISTINCT Nationality) AS different_nationalities
FROM banking_clients
GROUP BY Client_ID
HAVING COUNT(*) > 1
ORDER BY different_names DESC;


SELECT
    COUNT(*) AS duplicate_id_groups,
    SUM(total_records) AS affected_records,
    SUM(CASE
        WHEN different_names > 1 THEN 1
        ELSE 0
    END) AS ids_with_name_conflicts
FROM (
    SELECT
        Client_ID,
        COUNT(*) AS total_records,
        COUNT(DISTINCT Name) AS different_names
    FROM banking_clients
    GROUP BY Client_ID
    HAVING COUNT(*) > 1
) AS duplicate_analysis;


SELECT
    ORDINAL_POSITION,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'banking_analysis'
  AND TABLE_NAME = 'banking_clients'
ORDER BY ORDINAL_POSITION;

SELECT
    ORDINAL_POSITION,
    CONCAT('`', COLUMN_NAME, '`') AS exact_column_name,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'banking_analysis'
  AND TABLE_NAME = 'banking_clients'
ORDER BY ORDINAL_POSITION;

--Missing Values check: 

SELECT
    COUNT(*) AS total_records,

    SUM(Client_ID IS NULL OR TRIM(Client_ID) = '') AS missing_client_id,
    SUM(Name IS NULL OR TRIM(Name) = '') AS missing_name,
    SUM(Age IS NULL) AS missing_age,
    SUM(`Location ID` IS NULL) AS missing_location,
    SUM(`Joined Bank` IS NULL OR TRIM(`Joined Bank`) = '') AS missing_join_date,
    SUM(Nationality IS NULL OR TRIM(Nationality) = '') AS missing_nationality,
    SUM(Occupation IS NULL OR TRIM(Occupation) = '') AS missing_occupation,
    SUM(`Estimated Income` IS NULL) AS missing_income,
    SUM(`Bank Loans` IS NULL) AS missing_bank_loans,
    SUM(`Bank Deposits` IS NULL) AS missing_bank_deposits,
    SUM(`Credit Card Balance` IS NULL) AS missing_credit_balance
FROM banking_clients;
 
SELECT
    Client_ID,
    Name,
    Age
FROM banking_clients
WHERE Age IS NULL
   OR Age < 18
   OR Age > 100
ORDER BY Age;


SELECT
    Client_ID,
    Name,
    `Estimated Income`,
    `Credit Card Balance`,
    `Bank Loans`,
    `Bank Deposits`,
    `Checking Accounts`,
    `Saving Accounts`,
    `Business Lending`
FROM banking_clients
WHERE `Estimated Income` < 0
   OR `Credit Card Balance` < 0
   OR `Bank Loans` < 0
   OR `Bank Deposits` < 0
   OR `Checking Accounts` < 0
   OR `Saving Accounts` < 0
   OR `Business Lending` < 0
LIMIT 100;


SELECT
    COUNT(*) AS total_records,
    SUM(`Fee Structure` IS NULL OR TRIM(`Fee Structure`) = '') AS missing_fee_structure,
    SUM(`Loyalty Classification` IS NULL OR TRIM(`Loyalty Classification`) = '') AS missing_loyalty_classification,
    SUM(Nationality IS NULL OR TRIM(Nationality) = '') AS missing_nationality,
    SUM(Occupation IS NULL OR TRIM(Occupation) = '') AS missing_occupation
FROM banking_clients;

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

    COUNT(*) AS total_records,
    COUNT(DISTINCT Client_ID) AS distinct_client_ids,
    ROUND(AVG(Age), 2) AS average_age

FROM banking_clients

WHERE Age IS NOT NULL

GROUP BY age_group

ORDER BY MIN(Age);

-- Customer distribution by nationality
SELECT
    Nationality,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM banking_clients), 2) AS customer_percentage
FROM banking_clients
GROUP BY Nationality
ORDER BY total_customers DESC;

--  Customer distribution by occupation
SELECT
    Occupation,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Estimated Income`), 2) AS average_estimated_income
FROM banking_clients
GROUP BY Occupation
ORDER BY total_customers DESC;

--  Customer distribution by location
SELECT
    `Location ID`,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Estimated Income`), 2) AS average_estimated_income
FROM banking_clients
GROUP BY `Location ID`
ORDER BY total_customers DESC;

--  Customer distribution by joining-bank category
SELECT
    `Joined Bank`,
    COUNT(*) AS total_customers
FROM banking_clients
GROUP BY `Joined Bank`
ORDER BY total_customers DESC;


-- Banking contact distribution
SELECT
    `Banking Contact`,
    COUNT(*) AS total_customers
FROM banking_clients
GROUP BY `Banking Contact`
ORDER BY total_customers DESC;


--  Customer distribution by fee structure
SELECT
    `Fee Structure`,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Estimated Income`), 2) AS average_income
FROM banking_clients
GROUP BY `Fee Structure`
ORDER BY total_customers DESC;


--  Customer distribution by loyalty classification
SELECT
    `Loyalty Classification`,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Estimated Income`), 2) AS average_income
FROM banking_clients
GROUP BY `Loyalty Classification`
ORDER BY total_customers DESC;


--  Age group and loyalty classification analysis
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
    `Loyalty Classification`,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Estimated Income`), 2) AS average_income
FROM banking_clients
WHERE Age IS NOT NULL
GROUP BY age_group, `Loyalty Classification`
ORDER BY MIN(Age), total_customers DESC;
