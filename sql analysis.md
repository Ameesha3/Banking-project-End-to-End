# Banking Analytics — SQL Analysis Documentation

## 1. Overview

MySQL was used to perform business-focused analysis on the banking dataset.

The objective was to investigate portfolio composition, financial balances, customer segmentation, relationship coverage, and lending patterns through SQL queries.

The SQL analysis complements the Python data exploration and Power BI dashboard.

## 2. Database Structure

**Database:** `banking_analysis`

### Main Table: `banking_clients`

The main table contains banking records and financial attributes.

Important fields include:

| Column | Description |
|---|---|
| Client_ID | Client identifier |
| Name | Name field |
| Age | Age |
| Location ID | Location identifier |
| Joined Bank | Bank joining date |
| Banking Contact | Assigned banking contact |
| Nationality | Nationality |
| Occupation | Occupation |
| Fee Structure | Fee classification |
| Loyalty Classification | Loyalty segment |
| Estimated Income | Estimated income |
| Superannuation Savings | Superannuation savings |
| Amount of Credit Cards | Number of credit cards |
| Credit Card Balance | Credit card balance |
| Bank Loans | Bank loan balance |
| Bank Deposits | Bank deposit balance |
| Checking Accounts | Checking account balance |
| Saving Accounts | Savings account balance |
| Foreign Currency Account | Foreign currency account balance |
| Business Lending | Business lending balance |
| Properties Owned | Number of properties |
| Risk Weighting | Risk-weighting category |
| BRId | Banking relationship identifier |
| GenderId | Gender identifier |
| IAId | Investment advisor identifier |

### Lookup Tables

| Table | Purpose |
|---|---|
| banking_relationships | Banking relationship descriptions |
| genders | Gender descriptions |
| investment_advisors | Investment advisor information |

### Banking Relationship Join

The banking relationship lookup is connected to the main table using:

```sql
SELECT
    bc.*,
    br.banking_relationship
FROM banking_clients bc
JOIN banking_relationships br
    ON bc.BRId = br.br_id;
```

## 3. SQL Analysis Areas

### 3.1 Overall Portfolio Analysis

**Business Questions**
- What is the total recorded bank-loan balance?
- What is the total recorded deposit balance?
- What is the loan-to-deposit ratio?
- How much do deposits exceed loans?

**Analytical Approach**
- Aggregate financial balances using `SUM()`.
- Calculate the loan-to-deposit ratio.
- Compare aggregate loans and deposits.

**Key Result**

| Metric | Result |
|---|---:|
| Total Bank Loans | 1,774,158,466.46 |
| Total Bank Deposits | 2,014,680,581.77 |
| Loan-to-Deposit Ratio | 88.06% |
| Deposit Surplus | 240,522,115.31 |

### 3.2 Loyalty Classification Analysis

**Business Questions**
- Which loyalty segment has the largest recorded portfolio?
- How do loan and deposit balances vary across loyalty groups?
- Which segment has the highest loan-to-deposit ratio?

**Analytical Approach**
- Group records by `Loyalty Classification`.
- Aggregate loan and deposit balances.
- Calculate ratios for each segment.

**Key Findings**
- Jade is the largest segment by record count and aggregate balances.
- Platinum has the highest loan-to-deposit ratio at 92.33%.
- Gold has the lowest ratio at 86.45%.

### 3.3 Product Penetration Analysis

**Business Questions**
- How widely are selected banking products represented across loyalty groups?
- How many records have positive balances in selected financial fields?

**Analytical Approach**
- Group records by loyalty classification.
- Use conditional aggregation to count records with positive financial balances.
- Compare product-balance representation across groups.

**Interpretation**
Positive balances are used as proxies for product usage. They do not necessarily prove active product ownership.

### 3.4 Risk-Weighting Analysis

**Business Questions**
- How do financial balances vary across risk-weighting categories?
- Which category contains the largest recorded loan exposure?
- How does average estimated income differ across categories?

**Analytical Approach**
- Group records by `Risk Weighting`.
- Calculate record counts.
- Aggregate loans and deposits.
- Calculate average estimated income.

**Key Findings**
- Category 2 contains the largest number of records and aggregate loan exposure.
- Average estimated income increases from category 1 through category 5.
- Deposits exceed loans across all five categories.

**Interpretation Limitation**
The meaning and direction of the risk-weighting scale have not been verified.

### 3.5 Banking Contact and Relationship Coverage

**Business Questions**
- Which banking contacts have the largest assignment counts?
- How are records distributed across join dates?

**Analytical Approach**
- Group records by `Banking Contact`.
- Count assigned records.
- Group records by `Joined Bank` to examine onboarding-date distributions.

**Key Findings**
- Ernest Rivera has 77 reported assignments.
- Anthony Torres, Frank Brown, and Benjamin Kim each have 72 reported assignments.
- Join-date clusters contain up to four records on selected dates.

**Business Application**
The results can support relationship-manager workload monitoring and descriptive onboarding analysis.

### 3.6 Income Versus Deposit Analysis

**Business Questions**
- Which records have above-average estimated income but below-average deposits?
- Which records have positive deposits but zero recorded bank loans?

**Analytical Approach**
- Compare estimated income with the overall average.
- Compare bank deposits with the overall average.
- Filter records with positive deposits and zero recorded bank loans.

**Key Findings**
- The high-income/low-deposit screen identified 629 records.
- The deposit-without-loan screen identified 27 records.

**Business Application**
These groups can be investigated for potential deposit and lending product opportunities. The results do not establish customer eligibility or purchasing intent.

### 3.7 Age Demographic Analysis

**Business Questions**
- How are records distributed across age groups?
- How do average loan and deposit balances vary by age?

**Analytical Approach**
- Create age-group categories.
- Group records by age segment.
- Calculate record counts and average financial balances.

**Key Findings**
- Above 65 is the largest reported segment, with 865 records.
- The 56–65 group has the highest reported average deposits and loans.
- The Below 18 segment contains 39 records and requires additional validation.

### 3.8 Occupation-Level Business Lending

**Business Questions**
- Which occupations have the highest aggregate business-lending balances?
- Do the highest lending totals correspond to the largest record counts?

**Analytical Approach**
- Group records by occupation.
- Aggregate `Business Lending`.
- Count records.
- Sort by total business lending.

**Key Findings**
- Structural Analysis Engineer leads with 31,724,638.14 across 28 records.
- General Manager has 22,951,419.84 across 16 records.
- Associate Professor has 21,945,283.36 across 27 records.

**Business Application**
Occupation-level segmentation can help investigate lending concentration, but occupation alone cannot establish creditworthiness.

## 4. SQL Concepts Applied

The SQL analysis uses business-oriented techniques such as:

| SQL Concept | Application |
|---|---|
| `SELECT` | Retrieve required fields |
| `WHERE` | Filter records for business questions |
| `GROUP BY` | Segment financial and demographic data |
| `ORDER BY` | Rank categories and results |
| `COUNT()` | Count records |
| `SUM()` | Aggregate financial balances |
| `AVG()` | Calculate average financial values |
| `CASE` | Create conditional categories |
| `JOIN` | Combine main and lookup tables |
| CTEs | Structure multi-step analysis |
| Window Functions | Perform ranking and analytical comparisons |

Only retain techniques in this list that appear in your final saved SQL script.

## 5. Important Metric Definitions

### Loan-to-Deposit Ratio

\[
\text{Loan-to-Deposit Ratio} =
\frac{\text{Total Bank Loans}}{\text{Total Bank Deposits}}
\times 100
\]

### Deposit Surplus

\[
\text{Deposit Surplus} =
\text{Total Bank Deposits} - \text{Total Bank Loans}
\]

### Positive-Balance Product Proxy

A record with a financial balance greater than zero is treated as having a positive balance for that product field. This is a proxy for product usage, not confirmed active ownership.

## 6. SQL and Power BI Reconciliation

The MySQL analysis calculates the aggregate `Bank Loans` column.

Power BI uses the following measures:

```dax
Bank Loan =
SUM('Clients - Banking'[Bank Loans])

Business Lending =
SUM('Clients - Banking'[Business Lending])

Total Loan =
[Bank Loan] + [Business Lending] + [Credit Cards Balance]
```

With all Power BI dashboard filters selected:

- Power BI Bank Loan displays approximately $1.77bn.
- MySQL Bank Loans equals 1,774,158,466.46.
- The two results are consistent after rounding.

Power BI Total Loan is a composite KPI that includes Bank Loan, Business Lending, and Credit Cards Balance. It is not equivalent to the MySQL Bank Loans total.

## 7. Data Quality Considerations

- The dataset contains 3,000 records.
- Duplicate `Client_ID` values were identified: 59 duplicate groups affecting 119 records.
- Record counts must not be described as unique-customer counts without resolving duplicates.
- Financial totals may be affected by duplicate records.
- The risk-weighting scale has not been independently defined.
- The exact currency represented by the dashboard's `$` formatting has not been established.

## 8. Reproducibility

To reproduce the analysis:

1. Obtain the banking dataset from the repository.
2. Import the dataset into MySQL.
3. Create or select the `banking_analysis` database.
4. Verify the main and lookup table structures.
5. Run the saved SQL analysis queries.
6. Open the Power BI report and refresh its data connection.
7. Compare metrics only when their definitions and filters are aligned.

## 9. Conclusion

The MySQL analysis provides a structured approach to examining banking portfolio composition, loyalty segments, product-balance representation, risk-weighting categories, relationship coverage, income differences, age demographics, and occupation-level business lending.

The findings complement the Python analysis and Power BI dashboard, turning financial data into business-focused observations and potential areas for further investigation.