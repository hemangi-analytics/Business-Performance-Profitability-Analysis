
# Business Performance & Profitability Analysis

**An end-to-end business analytics project using SQL Server, Python, Statistics and Power BI.**

## 1. Project Overview

This project analyzes historical financial data to identify underperforming companies, understand financial drivers affecting profitability, and evaluate potential cost optimization opportunities.

The project follows a consulting-style analytical approach, transforming raw financial data into actionable business recommendations.

This is an independent portfolio case study based on a fictional consulting engagement.

## 2. Business Problem

High revenue does not always indicate strong profitability. Companies may generate significant revenue but experience declining profits due to high direct costs, operating expenses or other financial factors.

The objective is to help management understand these challenges and identify opportunities to improve financial performance.

## 3. Business Objectives

- Evaluate company and sector-level financial performance.
- Identify underperforming and loss-making companies.
- Investigate financial drivers affecting profitability.
- Compare financial performance against sector benchmarks.
- Identify unusually high operating and direct-cost ratios.
- Estimate potential savings through cost reduction scenarios.
- Provide evidence-based business recommendations.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data exploration |
| SQL Server & SSMS | Data cleaning, validation and business analysis |
| Python (Pandas, NumPy) | Statistical analysis and data transformation |
| Pearson Correlation | Financial relationship analysis |
| Interquartile Range (IQR) | Cost outlier detection |
| Power BI | Interactive dashboards and data visualization |
| DAX | KPI calculations and scenario analysis |

## 5. Dataset

Source: [New York Stock Exchange Dataset - Kaggle](https://www.kaggle.com/datasets/dgawlik/nyse)

The analysis uses two datasets:

- `fundamentals.csv` — Historical company financial statements.
- `securities.csv` — Company, sector and industry information.

| Dataset Information | Value |
|---|---:|
| Original financial records | 1,781 |
| Original distinct companies | 448 |
| Companies in selected reporting period | 447 |
| Sectors analyzed | 11 |
| Primary reporting period | 2013–2015 |

The period 2013–2015 was selected because company coverage was relatively consistent compared with other reporting years.

## 6. Project Workflow

Raw Data → Data Exploration → SQL Data Cleaning → Business Analysis → Python Statistical Analysis → Power BI Dashboards → Business Recommendations

### SQL Analysis

- Validated missing values and duplicate records.
- Converted financial columns into appropriate numeric data types.
- Standardized dates and derived reporting years.
- Created cleaned tables and analytical views.
- Combined financial and company information.
- Calculated financial KPIs and profitability ratios.
- Used CTEs, aggregations and window functions for business analysis.

### Python and Statistical Analysis

- Calculated financial and expense ratios.
- Performed descriptive statistical analysis.
- Used Pearson correlation to examine relationships between expense ratios and net profit margins.
- Applied IQR-based outlier detection within sector-year groups.
- Identified companies with unusually high cost ratios and below-benchmark operating margins.
- Modeled hypothetical cost reduction scenarios of 2%, 5% and 10%.
- Exported analytical datasets for Power BI.

### Power BI

- Developed a structured data model.
- Created DAX measures and financial KPIs.
- Implemented interactive filters and scenario controls.
- Designed three business-focused dashboards.

## 7. Dashboard 1 — Executive Overview

**Objective:** Understand overall financial performance and identify underperforming sectors.

![Executive Overview](executive_overview.png)

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | $26.61 Trillion |
| Total Net Income | $2.27 Trillion |
| Net Profit Margin | 8.54% |
| Total Companies | 447 |
| Total Sectors | 11 |

### Key Findings

- Revenue remained relatively stable during 2013–2015, while net income declined.
- Consumer Staples generated the highest cumulative sector revenue.
- Energy recorded the lowest sector net profit margin at 3.45%.
- High revenue did not necessarily translate into higher profitability.

## 8. Dashboard 2 — Profitability & Cost Analysis

**Objective:** Identify financial factors associated with weak profitability.

![Profitability and Cost Analysis](profitability_analysis.png)

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Gross Profit Margin | 35.61% |
| Operating Profit Margin | 11.28% |
| Operating Expense Ratio | 24.33% |
| Loss-Making Companies | 20 |

### Key Findings

- 20 companies recorded negative cumulative net income.
- Consumer Staples had a high cost-of-revenue ratio of 73.62%.
- Energy and Materials also showed high direct-cost ratios.
- Consumer Staples showed a negative correlation of -0.71 between SG&A ratio and net profit margin.

The correlation results indicate potential areas for investigation rather than proven causes of declining profitability.

## 9. Dashboard 3 — Cost Optimization & Financial Impact

**Objective:** Identify cost optimization opportunities and estimate their potential financial impact.

![Cost Optimization](cost_optimization.png)

### Scenario Analysis

| Hypothetical Cost Reduction | Estimated Potential Savings |
|---|---:|
| 2% | $9.304 Billion |
| 5% | $23.26 Billion |
| 10% | $46.521 Billion |

### Key Findings

- Identified 25 companies as candidates for further cost investigation.
- A hypothetical 5% reduction in selected costs produces estimated savings of $23.26 billion.
- The candidate companies' combined operating margin could increase from 4.88% to 7.13%.
- Industrials and Energy collectively account for approximately 44.4% of the modeled savings.

These figures represent hypothetical scenario estimates, not actual realized savings.

## 10. Business Recommendations

| Priority | Target | Recommendation |
|---|---|---|
| High | Energy | Investigate low profitability, direct costs and exceptional losses. |
| High | Industrials | Validate identified COGS and SG&A optimization opportunities. |
| High | Consumer Staples | Review administrative expenses, selling costs and channel profitability. |
| High | Loss-making companies | Investigate revenue performance and financial losses before implementing cost reductions. |
| Medium | Materials | Review procurement, production costs and supplier performance. |

Management should validate each opportunity using detailed operational and financial data before implementing recommendations.

## 11. Assumptions and Limitations

- The analysis uses historical financial data.
- Company coverage varies across reporting years.
- Correlation does not establish causation.
- Sector benchmarks may not capture differences between individual business models.
- Correlation analysis includes all available reporting years, while the primary dashboards focus on 2013–2015.
- Cost reduction scenarios assume unchanged revenue and other expenses.
- Implementation costs and operational risks are not included.
- Department-level and supplier-level data were unavailable.
- Full source-level reconciliation and independent reproduction remain additional validation steps.

## 12. Business Value

This project demonstrates how financial data can support business decisions through:

- Performance monitoring
- Profitability assessment
- Financial benchmarking
- Cost optimization
- Statistical analysis
- Scenario planning
- Evidence-based recommendations

## 13. Skills Demonstrated

SQL | Python | Pandas | NumPy | Power BI | DAX | Data Cleaning | Financial Analysis | Business Analytics | Statistical Analysis | Correlation | IQR | Data Modeling | Scenario Analysis | Data Storytelling

## Author

**Hemangi Manjrekar**

Aspiring Data Analyst | SQL | Python | Power BI | Excel

[GitHub Portfolio](https://github.com/hemangi-analytics)
