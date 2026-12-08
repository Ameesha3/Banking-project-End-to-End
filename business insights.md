# Banking Analytics — Business Insights Report

## 1. Executive Summary

This report presents the findings from a banking analytics project using Python, MySQL, and Power BI.

The analysis covers:
- Banking portfolio composition.
- Loyalty classification.
- Product-balance distribution.
- Risk-weighting categories.
- Banking contact allocation.
- Income and deposit gaps.
- Age demographics.
- Occupation-level business lending.
- Interactive Power BI reporting.

The dataset contains 3,000 records and 25 columns. Duplicate `Client_ID` values were identified, so record counts must not automatically be treated as unique-customer counts.

**Currency convention:** The Power BI dashboard displays `$` formatting. The exact dollar currency is not established by the dataset.

---

## 2. Overall Banking Portfolio

**Business Question:** How does the recorded bank-loan portfolio compare with deposits?

| Metric | Result |
|---|---:|
| Total Bank Loans | 1,774,158,466.46 |
| Total Bank Deposits | 2,014,680,581.77 |
| Loan-to-Deposit Ratio | 88.06% |
| Deposit Surplus over Loans | 240,522,115.31 |

### Business Insight
- Recorded deposits exceed bank loans by approximately 240.52 million.
- The loan-to-deposit ratio is 88.06%.
- The recorded deposit portfolio is larger than the recorded bank-loan portfolio.

### Business Implication
- The loan-to-deposit ratio can be monitored as an indicator of the relationship between lending and deposits.
- The difference between deposits and loans provides a starting point for further funding and liquidity analysis.
- A complete liquidity assessment requires additional information, including cash reserves, liabilities, and regulatory requirements.

---

## 3. Loyalty Classification Analysis

**Business Question:** How do financial balances differ across loyalty segments?

| Loyalty | Records | Total Loans | Total Deposits | Loan-to-Deposit Ratio |
|---|---:|---:|---:|---:|
| Jade | 1,331 | 806,154,486.53 | 927,143,774.80 | 86.95% |
| Silver | 767 | 452,950,277.96 | 504,963,110.49 | 89.70% |
| Gold | 585 | 336,010,176.27 | 388,664,979.02 | 86.45% |
| Platinum | 317 | 179,043,525.70 | 193,908,717.46 | 92.33% |

### Business Insight
- Jade is the largest segment by record count and aggregate loan and deposit balances.
- Platinum has the highest loan-to-deposit ratio at 92.33%.
- Gold has the lowest ratio at 86.45%.
- Deposits exceed loans across all four loyalty segments.

### Business Implication
- Jade represents the largest recorded portfolio segment and may warrant attention in portfolio monitoring.
- Platinum's higher ratio makes it useful to monitor when comparing lending exposure with deposits.
- Loyalty classification supports segmentation but does not independently establish profitability or creditworthiness.

---

## 4. Product Penetration by Loyalty Segment

**Business Question:** How widely are selected banking products represented across loyalty segments?

### Business Insight
- Positive deposit, loan, and business-lending balances are widespread across loyalty groups.
- The reported differences between loyalty segments are relatively small.
- Positive financial balances serve as proxies for product usage.

### Business Implication
- More detailed account-level information could help identify meaningful cross-selling opportunities.
- Transaction activity, account status, and deduplicated customer records would improve the reliability of product-penetration analysis.

**Limitation:** A positive balance does not necessarily prove active product ownership. Exact penetration percentages should only be published after verifying the complete original query output and column definitions.

---

## 5. Risk-Weighting Analysis

**Business Question:** How do loan balances, deposits, and income vary across risk-weighting categories?

| Risk Weighting | Records | Total Loans | Total Deposits | Average Estimated Income |
|---|---:|---:|---:|---:|
| 1 | 836 | 279,384,636.19 | 316,214,102.01 | 77,539.98 |
| 2 | 1,222 | 703,608,971.10 | 799,520,871.07 | 159,256.78 |
| 3 | 460 | 361,852,057.13 | 404,615,119.27 | 246,057.65 |
| 4 | 322 | 273,278,143.54 | 312,421,394.22 | 284,741.65 |
| 5 | 160 | 156,034,658.50 | 181,909,095.20 | 310,040.98 |

### Business Insight
- Category 2 has the highest record count and aggregate loan and deposit balances.
- Average estimated income increases from category 1 through category 5.
- Category 5 has the highest average estimated income and the lowest record count.
- Deposits exceed loans in every category.

### Business Implication
- Category 2 represents the largest recorded lending exposure among the categories.
- Income differences across categories may help support additional financial segmentation.
- Combining risk-weighting information with repayment history, delinquency, and default data would provide a stronger basis for credit-risk assessment.

**Limitation:** The definition and direction of the risk-weighting scale have not been verified. Category 5 should not automatically be described as the highest-risk category.

---

## 6. Banking Relationship and Contact Allocation

**Business Question:** How are records distributed across banking contacts and join dates?

### Business Insight
- Ernest Rivera has the highest reported contact assignment count, with 77 records.
- Anthony Torres, Frank Brown, and Benjamin Kim each have 72 reported assignments.
- Join-date analysis shows small clusters, with a maximum of four records on dates such as 17-03-2019, 03-02-2020, and 19-06-2020.

### Business Implication
- Contact assignment counts can support relationship-manager workload monitoring.
- Workload planning should use verified unique-customer records rather than unvalidated row counts.
- Join-date clusters provide descriptive information but do not establish seasonal onboarding trends.
- Service-level performance and response-time data would be required to evaluate service quality.

---

## 7. Income Versus Deposit Gap

**Business Question:** Are there records with high estimated income but comparatively low deposits?

### Business Insight
- The high-income/low-deposit analysis identified 629 records with above-average estimated income and below-average bank deposits.
- Some records showed estimated income of approximately 477K–513K while holding between zero and 154,460.70 in bank deposits.
- The deposit-without-loan analysis identified 27 records with positive deposits and zero recorded bank loans.
- The highest deposit balances in this group were approximately 2.54 million, 2.33 million, and 1.93 million.

### Business Implication
- High-income/low-deposit records may be investigated for suitable savings, term-deposit, or cash-management products.
- Records with high deposits and no recorded bank loans may be evaluated for appropriate lending products.
- A zero loan balance does not establish credit eligibility. Lending decisions require affordability, credit history, repayment capacity, risk assessment, and customer consent.

---

## 8. Age Demographics

**Business Question:** How do financial balances differ across age groups?

| Age Group | Records | Average Deposits | Average Loans |
|---|---:|---:|---:|
| Above 65 | 865 | 639,861.55 | 578,146.02 |
| 56–65 | Not supplied | 711,594.60 | 615,858.86 |
| 18–25 | 327 | 657,071.35 | 575,704.89 |
| Below 18 | 39 | 671,311.27 | 562,180.24 |

### Business Insight
- Above 65 is the largest reported age group, with 865 records.
- The 56–65 group has the highest reported average deposits and average loans.
- The 18–25 group also shows substantial average balances.
- The Below 18 group contains 39 records and has relatively high reported average balances.

### Business Implication
- Older age groups may warrant further analysis for retirement planning, wealth preservation, and accessible banking services.
- Younger adult records may be relevant to savings and financial-education products.
- Below 18 records require validation of account ownership, guardian arrangements, and age data before drawing product-related conclusions.

---

## 9. Occupation and Business Lending

**Business Question:** Which occupations account for the highest reported business-lending totals?

| Occupation | Total Business Lending | Records |
|---|---:|---:|
| Structural Analysis Engineer | 31,724,638.14 | 28 |
| Automation Specialist IV | 23,923,074.61 | 22 |
| Database Administrator III | 23,639,520.42 | 23 |
| General Manager | 22,951,419.84 | 16 |
| Assistant Manager | 22,065,420.48 | 18 |
| Associate Professor | 21,945,283.36 | 27 |

### Business Insight
- Structural Analysis Engineer has the highest reported business-lending total at approximately 31.72 million.
- Automation Specialist IV and Database Administrator III follow at approximately 23.92 million and 23.64 million.
- General Manager records account for approximately 22.95 million across 16 records.
- Higher aggregate lending does not necessarily correspond to a higher record count.

### Business Implication
- Commercial banking teams can examine occupation-level lending concentration.
- Combining occupation with income, risk-weighting, and repayment history may support better borrower segmentation.
- Occupation alone should not determine creditworthiness or lending eligibility.

---

## 10. Power BI Dashboard Analysis

With all dashboard filters selected, the Loan Analysis page displays the following KPIs:

| KPI | Displayed Value |
|---|---:|
| Total Loan | $4.38bn |
| Bank Loan | $1.77bn |
| Business Lending | $2.60bn |
| Credit Cards Balance | $9.53M |

### DAX Measure Definitions

```dax
Bank Loan =
SUM('Clients - Banking'[Bank Loans])

Business Lending =
SUM('Clients - Banking'[Business Lending])

Total Loan =
[Bank Loan] + [Business Lending] + [Credit Cards Balance]
```

### Dashboard Analysis
The dashboard includes:
- Loan Analysis.
- Deposit Analysis.
- Home.
- Summary.
- Drill Through.
- Banking relationship, gender, investment advisor, and time-period filters.
- Bank loan by income band, nationality, and banking relationship.

### SQL and Power BI Reconciliation

The MySQL Bank Loans result is 1,774,158,466.46. The Power BI Bank Loan KPI displays approximately $1.77bn with all filters selected.

These results are consistent after rounding.

The Power BI Total Loan KPI is a broader composite measure that combines Bank Loan, Business Lending, and Credit Cards Balance. It should not be compared directly with the MySQL Bank Loans total.

The dashboard's `$` symbol does not establish the exact dollar currency.

---

## 11. Overall Business Takeaways

1. Recorded deposits exceed recorded bank loans.
2. Jade is the largest loyalty segment by record count and aggregate balances.
3. Platinum has the highest loan-to-deposit ratio among loyalty groups.
4. Positive balances in selected products are widespread across loyalty segments.
5. Risk-weighting categories show different portfolio sizes and income profiles.
6. Category 2 contains the largest recorded loan exposure.
7. Relationship-manager assignments are concentrated among several contacts.
8. The high-income/low-deposit screen identifies potential deposit-mobilization opportunities.
9. Records with deposits and no recorded bank loans may warrant further lending-product evaluation.
10. Age and occupation segmentation reveal differences in recorded financial balances and lending concentration.

---

## 12. Data Quality and Limitations

- The dataset contains 3,000 records and 25 columns.
- There are 59 duplicate `Client_ID` groups affecting 119 records.
- Record counts should not be interpreted as verified unique-customer counts.
- Duplicate records may affect aggregate financial totals.
- Positive balances are proxies for product usage, not confirmation of active product ownership.
- Risk-weighting definitions and direction have not been verified.
- Estimated income is not necessarily verified or disposable income.
- A zero loan balance does not establish credit eligibility.
- Records below age 18 require validation.
- Occupation-level lending totals do not establish occupation-specific credit risk.
- Profitability cannot be calculated without revenue, cost, and expense information.
- Actual credit risk cannot be established without repayment, delinquency, and default information.
- The exact dollar currency represented by the dashboard's `$` formatting has not been established.

## 13. Conclusion

The analysis provides a structured overview of the recorded banking portfolio, loyalty classifications, product balances, risk-weighting categories, relationship-manager assignments, income gaps, age demographics, and occupation-level business lending.

The findings identify potential areas for portfolio monitoring, customer segmentation, deposit mobilization, and lending-product evaluation.

Further validation using deduplicated records, verified business definitions, and additional credit-performance information would improve the reliability of future business decisions.