# Banking Analytics | Python, MySQL & Power BI

An end-to-end banking analytics project focused on financial portfolio analysis, customer segmentation, lending patterns, and business insights using Python, MySQL, and Power BI.

## Project Overview

This project explores banking data to understand financial balances, customer demographics, loyalty classifications, banking relationships, income profiles, and lending patterns.

The project follows an analytical workflow:

**Python → MySQL → Power BI → Business Insights**

- **Python:** Data exploration, data quality checks, data preparation, statistical analysis, and visualization.
- **MySQL:** Business-focused SQL analysis, aggregations, segmentation, joins, and portfolio analysis.
- **Power BI:** Interactive dashboards, KPIs, filters, and financial reporting.

The objective is to transform raw banking data into meaningful business findings that can support portfolio monitoring, customer segmentation, and banking decision-making.

## Business Objectives

- Analyze the overall loan and deposit portfolio.
- Understand financial characteristics across loyalty classifications.
- Examine customer income, age, nationality, and occupation patterns.
- Analyze banking product balances and lending distribution.
- Compare portfolio characteristics across risk-weighting categories.
- Examine banking relationship and relationship-manager assignments.
- Identify potential deposit-mobilization and lending opportunities.
- Develop interactive Power BI reports for business users.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and analysis |
| Pandas | Data manipulation and preparation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Business-focused SQL analysis |
| Power BI | Interactive dashboards and reporting |
| Jupyter Notebook | Python development |
| GitHub | Version control and documentation |

## Project Workflow

### 1. Python — Data Exploration and Preparation

The Python notebook covers:

- Dataset loading and structural exploration.
- Dataset dimensions and data types.
- Missing-value and duplicate checks.
- Date conversion for the `Joined Bank` field.
- Creation of income bands.
- Descriptive statistics for financial and demographic variables.
- Numerical and categorical variable exploration.
- Correlation analysis.
- Statistical visualizations.

### 2. MySQL — Business Analysis

MySQL was used to investigate business questions through aggregations, grouping, filtering, joins, and analytical queries.

Analysis areas include:

- Overall banking portfolio analysis.
- Loan and deposit comparisons.
- Loyalty classification analysis.
- Banking product-balance distribution.
- Income and financial segmentation.
- Risk-weighting analysis.
- Banking relationship and contact allocation.
- Age-group analysis.
- Occupation-level business lending.
- High-income/low-deposit analysis.
- Deposit records without recorded bank loans.
- CTE and window-function analysis.

### 3. Power BI — Interactive Dashboard

The Power BI reports provide interactive financial and customer analysis.

**Loan Analysis**
- Total Loan, Bank Loan, Business Lending, and Credit Cards KPIs.
- Bank Loan by Banking Relationship.
- Bank Loan by Income Band.
- Bank Loan by Nationality.
- Financial balances by engagement period.
- Banking Relationship, Gender, Investment Advisor, and time-period filters.

**Other dashboard pages**
- Home
- Deposit Analysis
- Summary
- Drill Through

Dashboard screenshots and Power BI report files are included in the repository.

## Key Business Findings

### 1. Overall Loan and Deposit Portfolio

| Metric | MySQL Result |
|---|---:|
| Total Bank Loans | 1,774,158,466.46 |
| Total Bank Deposits | 2,014,680,581.77 |
| Loan-to-Deposit Ratio | 88.06% |
| Deposits Exceed Loans By | 240,522,115.31 |

**Business Insight:** Recorded deposits exceed recorded bank loans. The loan-to-deposit ratio is 88.06%.

**Business Implication:** Monitoring the loan-to-deposit ratio can help evaluate the relationship between lending and deposits. Further liquidity assessment would require additional financial information.

### 2. Loyalty Classification

- Jade is the largest loyalty segment, with 1,331 records and the highest aggregate loan and deposit balances.
- Platinum has the highest loan-to-deposit ratio at 92.33%.
- Gold has the lowest ratio at 86.45%.

**Business Insight:** Portfolio size and loan-to-deposit patterns vary across loyalty classifications.

### 3. Risk-Weighting Analysis

- Category 2 has the highest number of records and aggregate loan exposure.
- Average estimated income increases from category 1 through category 5.
- Deposits exceed loans across all five categories.

**Business Insight:** Risk-weighting categories contain different portfolio sizes and income profiles. The scale's meaning and direction have not been independently verified.

### 4. Income and Deposit Opportunities

- The high-income/low-deposit analysis identified 629 records.
- The deposit-without-loan analysis identified 27 records.

**Business Insight:** These groups may represent potential opportunities for further investigation into suitable deposit and lending products. Lending eligibility cannot be established from these balances alone.

### 5. Age and Occupation Analysis

- Above 65 is the largest reported age group, with 865 records.
- The 56–65 group has the highest reported average deposits and average loans.
- Structural Analysis Engineer has the highest reported occupation-level business-lending total, approximately 31.72 million across 28 records.

**Business Insight:** Age and occupation segmentation reveal differences in financial balances and business-lending concentration.

### 6. Banking Relationship Coverage

- Ernest Rivera has the highest reported banking-contact assignment count, with 77 records.
- Anthony Torres, Frank Brown, and Benjamin Kim each have 72 reported assignments.

**Business Insight:** Relationship-manager assignment counts can support workload monitoring and portfolio allocation analysis.

## Power BI KPI Definitions and SQL Reconciliation

With all dashboard filters selected, the Loan Analysis page displays:

| Power BI KPI | Displayed Value |
|---|---:|
| Total Loan | $4.38bn |
| Bank Loan | $1.77bn |
| Business Lending | $2.60bn |
| Credit Cards Balance | $9.53M |

The DAX measures are defined as:

```dax
Bank Loan =
SUM('Clients - Banking'[Bank Loans])

Business Lending =
SUM('Clients - Banking'[Business Lending])

Total Loan =
[Bank Loan] + [Business Lending] + [Credit Cards Balance]
```

**Metric clarification:**

- MySQL `SUM(Bank Loans)` calculates the Bank Loans column.
- Power BI Bank Loan uses the same underlying column.
- The MySQL result of 1,774,158,466.46 is consistent with the Power BI Bank Loan KPI of approximately $1.77bn when all filters are selected.
- Power BI Total Loan is a broader composite KPI that adds Bank Loan, Business Lending, and Credit Cards Balance.

The dashboard uses `$` formatting. The specific dollar currency has not been independently established.

## Repository Structure

Recommended repository organization:

```text
Banking-project-End-to-End/
│
├── README.md
│
├── Python/
│   └── Banking code.ipynb
│
├── SQL/
│   └── Banking_Analysis.sql
│
├── PowerBI/
│   ├── Banking Dashboard.pbix
│   └── Banking Dashboard 2nd.pbix
│
├── Images/
│   ├── Home Page.png
│   ├── Home page 2.png
│   ├── Home page3.png
│   ├── Loan Analysis.png
│   ├── Loan Analysis2.png
│   ├── Deposit Analysis.png
│   ├── Deposit Analysis2.png
│   ├── summary.png
│   └── drill through.png
│
├── docs/
│   ├── business_insights.md
│   └── sql_analysis_documentation.md
│
├── banking Dataset.zip
└── requirements.txt
```

## Detailed Documentation

- [Business Insights Report](https://github.com/Ameesha3/Banking-project-End-to-End/blob/main/business%20insights.md)
- [SQL Analysis Documentation](https://github.com/Ameesha3/Banking-project-End-to-End/blob/main/sql%20analysis.md)

## Data Quality and Limitations

- The dataset contains 3,000 records and 25 columns.
- Duplicate `Client_ID` values were identified: 59 duplicate groups affecting 119 records.
- Record counts should not be interpreted as verified unique-customer counts.
- Positive balances are proxies for product usage, not proof of active product ownership.
- Risk-weighting category definitions and direction have not been independently verified.
- Estimated income is not necessarily verified or disposable income.
- A zero loan balance does not establish lending eligibility.
- Profitability cannot be calculated without cost, expense, and revenue information.
- Actual credit risk cannot be established without repayment, delinquency, and default information.
- The exact dollar currency represented by the dashboard's `$` formatting has not been established.

## Business Value

This project demonstrates how banking data can be transformed into structured analysis and business reporting to support:

- Financial portfolio monitoring.
- Customer and loyalty segmentation.
- Loan and deposit analysis.
- Relationship-manager workload analysis.
- Income and occupation-based segmentation.
- Potential deposit-mobilization opportunities.
- Business-lending concentration analysis.
- Interactive financial reporting.

## Future Improvements

- Resolve duplicate customer identifiers and validate the customer-level data grain.
- Add repayment and delinquency information for credit-performance analysis.
- Incorporate operating costs and revenue to examine profitability.
- Validate risk-weighting definitions.
- Improve product ownership and transaction activity analysis.
- Introduce automated data-quality testing and reporting.

## Project Highlights

**Python:** Data Exploration, Preparation, Statistical Analysis, Visualization

**MySQL:** Business Queries, Aggregations, Joins, CTEs, Window Functions

**Power BI:** Interactive Dashboards, KPIs, Segmentation, Business Reporting

**Business Focus:** Banking Portfolio Analysis, Customer Segmentation, Loan and Deposit Analysis, Lending Patterns, and Business Insights
