# Banking Transaction & Fraud Analysis

An end-to-end data analytics project exploring banking transactions and identifying patterns associated with fraudulent activity using Python, MySQL, and Power BI.

## Project Overview

This project analyses 594,643 banking transactions to understand transaction behaviour, investigate fraudulent activity, identify high-risk categories and merchants, and evaluate the financial impact of fraud.

The project follows an end-to-end data analytics workflow, from data understanding and cleaning to SQL-based analysis and interactive dashboard development.

## Project Objectives

- Analyse banking transaction patterns.
- Identify fraudulent and legitimate transactions.
- Examine fraud across transaction categories and merchants.
- Investigate customer-level and demographic patterns.
- Analyse the relationship between transaction amounts and fraud.
- Develop an interactive Power BI dashboard.
- Derive actionable business insights and recommendations.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation and numerical analysis |
| Matplotlib & Seaborn | Data visualisation |
| MySQL | Database management and SQL analysis |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Python analysis environment |
| Git & GitHub | Version control and project documentation |

## Dataset

**Dataset:** BankSim – Synthetic Data from a Bank Payments Simulator

**Source:** [BankSim Dataset on Kaggle](https://www.kaggle.com/datasets/ntnu-testimon/banksim1)

- Total records: 594,643
- Original columns: 10
- Analysis-ready columns: 8
- Unique customers: 4,112
- Unique merchants: 50
- Time steps: 180

The dataset is synthetic and was created to simulate banking payment transactions.

## Project Workflow

### 1. Data Understanding
- Loaded and inspected the original dataset.
- Examined data types, dimensions, and statistical summaries.
- Identified unique values and missing data.
- Analysed the initial fraud distribution.

### 2. Data Cleaning & Preparation
- Removed unnecessary quotation marks from categorical values.
- Checked for missing and duplicate records.
- Removed constant ZIP-code columns.
- Prepared an analysis-ready dataset.

### 3. Exploratory Data Analysis – Python
- Analysed fraud distribution.
- Examined transaction amount patterns.
- Investigated fraud across categories and merchants.
- Explored customer and demographic patterns.
- Analysed time-based transaction behaviour.

### 4. SQL Analysis – MySQL
Performed SQL analysis to investigate:
- Overall transaction statistics.
- Fraud distribution and financial impact.
- Category-level fraud patterns.
- Merchant-level fraud activity.
- Customer-level transaction behaviour.
- Demographic patterns.
- Time-based trends.
- Transaction amount ranges.

### 5. Dashboard Development – Power BI
Developed a two-page interactive dashboard:

**Fraud Overview**
- Key performance indicators.
- Fraud status distribution.
- Fraud rate by transaction category.
- Top merchants by fraudulent transaction amount.
- Fraud rate by transaction amount range.
- Transaction volume and fraud trends over time.

**Risk Analysis**
- Top merchants by fraudulent transaction count.
- Top customers by fraudulent transaction amount.
- Fraudulent amount by category.
- Merchant and customer fraud rates.
- Fraudulent transactions by age and gender categories.

## Dashboard Preview

### Fraud Overview

![Fraud Overview Dashboard](visuals/fraud_overview.png)

### Risk Analysis

![Risk Analysis Dashboard](visuals/risk_analysis.png)

## Key Business Insights

1. **Financial Impact:** Fraudulent transactions represent approximately 1.21% of all transactions but account for 16.96% of the total transaction value.

2. **Transaction Amount:** The average fraudulent transaction amount (₹530.93) is approximately 16.67 times higher than the average legitimate transaction amount (₹31.85).

3. **Category Risk:** Leisure has the highest observed fraud rate at 94.99%, while sports and toys records the highest fraudulent transaction count at 1,982.

4. **Merchant Risk:** Merchant M1294758098 has the highest observed fraud rate at 96.34%. Merchant M480139044 records the highest fraudulent transaction count at 1,634.

5. **Customer Patterns:** Customer C1350963410 records the highest fraudulent transaction count at 144, while C910454738 has the highest fraud rate among customers with at least 10 transactions.

6. **Transaction Value:** The ₹500–999.99 transaction range has the highest observed fraud rate at 96.26%.

7. **Time-Based Patterns:** The dataset contains exactly 40 fraudulent transactions at every time step, despite changes in overall transaction volume.

## Business Recommendations

- Prioritise monitoring of high-value transactions.
- Develop category-specific fraud monitoring rules.
- Evaluate merchant risk using fraud rate, transaction count, and financial impact.
- Use behavioural analysis to identify unusual transaction patterns.
- Monitor transaction volume and fraud rates together.
- Avoid using demographic characteristics as standalone fraud indicators.

## Dataset Limitations

- The dataset is synthetic and may not represent real banking behaviour.
- Demographic values are coded and should not be interpreted without supporting documentation.
- The constant number of fraudulent transactions per time step is an unusual dataset characteristic.
- Observed relationships do not establish causation.
- Customer and merchant identifiers are pseudonymous.

## Project Structure

```text
Banking-Fraud-Analysis/
│
├── data/
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   └── 02_exploratory_data_analysis.ipynb
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_import.sql
│   └── 03_exploratory_data_analysis.sql
│
├── dashboard/
│   └── Banking_Fraud_Analysis.pbix
│
├── visuals/
│   ├── fraud_overview.png
│   └── risk_analysis.png
│
└── README.md
```

## Author

**Shreya Gaikwad**

Aspiring Data Analyst | Python | SQL | Power BI

[LinkedIn](https://www.linkedin.com/in/shreya-gaikwad-110636342) · [GitHub](https://github.com/shreyagaikwad467)