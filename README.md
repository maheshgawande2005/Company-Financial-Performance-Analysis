# Company Financial Performance Analysis

### A Comparative Financial Analysis of Apple, Microsoft and Alphabet Using SEC EDGAR

## 📄 Project Report

[View Company Financial Performance Analysis Report (PDF)](https://github.com/maheshgawande2005/Company-Financial-Performance-Analysis/blob/main/Business_Insights_and_Recommendations_Report.pdf)

## Project Overview

This is an end-to-end financial data analytics project comparing the financial performance of three leading technology companies: Apple, Microsoft and Alphabet.

The project uses publicly available financial data from the SEC EDGAR database to analyse revenue growth, profitability, operating cash flow, capital expenditure, free cash flow and balance-sheet strength.

Python was used for financial data extraction, cleaning and exploratory analysis, MySQL for data storage and SQL-based analysis, and Power BI for developing an interactive financial performance dashboard.

The objective was to transform raw financial data into meaningful insights that support comparative financial analysis and business decision-making.

## Business Objectives

- Compare revenue growth and financial performance across companies.
- Evaluate gross, operating and net profitability.
- Analyse operating cash flow, capital expenditure and free cash flow.
- Assess balance-sheet structure and financial leverage.
- Identify key financial strengths and differences.
- Develop data-driven business insights and recommendations.
- Present findings through an interactive Power BI dashboard.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data extraction, cleaning and analysis |
| Pandas and NumPy | Data manipulation and calculations |
| Matplotlib and Seaborn | Exploratory data visualisation |
| MySQL | Data storage and SQL analysis |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Analysis and documentation |
| SEC EDGAR | Financial data source |
| GitHub | Project version control and portfolio |

## Project Workflow

1. **Data Collection:** Retrieved company financial facts from SEC EDGAR CompanyFacts JSON files.
2. **Data Extraction:** Extracted annual financial statement metrics using Python.
3. **Data Cleaning:** Checked missing values, duplicates, financial records and data consistency.
4. **SQL Analysis:** Imported financial datasets into MySQL and performed comparative financial queries.
5. **Exploratory Data Analysis:** Analysed revenue, profitability, cash flow, capital expenditure and balance-sheet trends.
6. **Dashboard Development:** Created a five-page interactive Power BI dashboard.
7. **Business Insights:** Identified financial strengths, performance differences and business recommendations.

## Dataset Information

- **Companies:** Apple, Microsoft and Alphabet.
- **Source:** SEC EDGAR CompanyFacts.
- **Total annual source records:** 54.
- **Analysis-ready records:** 52.
- **Excluded incomplete records:** 2.
- **Common comparison period:** Fiscal-year labels 2016–2025.
- **Currency:** USD millions unless otherwise specified.

The companies have different fiscal-year ending dates, so fiscal-year labels are not necessarily identical calendar periods.

Missing financial values were retained as missing rather than assumed to be zero. Metric averages are calculated using available observations.

## Key Analysis Areas

### 1. Revenue Analysis

- Annual revenue trends.
- Year-over-year revenue growth.
- Comparative revenue performance.
- Long-term revenue trajectory.

### 2. Profitability Analysis

- Gross profit margin.
- Operating profit margin.
- Net profit margin.
- Operating expense analysis.
- Research and development expenditure.

### 3. Cash Flow Analysis

- Operating cash flow.
- Investing and financing cash flows.
- Capital expenditure.
- Free cash flow.
- Free cash flow margin.
- Cash conversion ratio.

Free cash flow was calculated as:

`Free Cash Flow = Operating Cash Flow - Capital Expenditure`

Capital expenditure represents payments to acquire property, plant and equipment (PP&E), based on the SEC US-GAAP tag `PaymentsToAcquirePropertyPlantAndEquipment`.

### 4. Balance Sheet Analysis

- Total assets.
- Total liabilities.
- Stockholders' equity.
- Total liabilities-to-equity ratio.
- Comparative financial structure.

The liabilities-to-equity ratio was calculated as:

`Total Liabilities / Stockholders' Equity`

This is a total-liabilities-based leverage measure, not an interest-bearing debt-to-equity ratio.

### 5. Data Quality and Validation

- Missing and incomplete financial records.
- Analysis-ready record identification.
- Operating-income reconciliation.
- Financial calculation validation.
- Source data completeness and consistency.

## Key Findings

The following findings are based on the common comparison period, fiscal-year labels 2016–2025.

Values represent averages of available annual observations for each metric.

| Metric | Alphabet | Apple | Microsoft |
|---|---:|---:|---:|
| Average Revenue Growth | 18.62% | 6.46% | 11.83% |
| Average Gross Margin | 57.24% | 41.43% | 67.23% |
| Average Operating Margin | 26.23% | 28.34% | 37.73% |
| Average Net Profit Margin | 23.49% | 23.42% | 30.55% |
| Average FCF Margin | 21.83% | 25.21% | 30.11% |
| Average CapEx / Revenue | 13.72% | 3.71% | 12.86% |
| Average Liabilities-to-Equity | 0.37x | 3.69x | 1.40x |

### Business Insights

- **Revenue Growth:** Alphabet recorded the highest average revenue growth among the three companies.
- **Revenue and Cash Flow:** Apple recorded the highest average revenue and operating cash flow.
- **Profitability:** Microsoft demonstrated the highest average gross, operating and net profit margins.
- **Free Cash Flow:** Microsoft achieved the highest average free cash flow margin, indicating stronger free cash flow generation relative to revenue.
- **Capital Expenditure:** Apple had the lowest average capital expenditure relative to revenue.
- **Financial Leverage:** Alphabet recorded the lowest average total liabilities-to-equity ratio.

## Business Recommendations

Based on the comparative financial analysis, the following recommendations can be considered:

### 1. Alphabet – Maintain Growth While Monitoring Capital Investment

- Continue evaluating the returns generated by capital-intensive investments.
- Monitor capital expenditure relative to revenue and free cash flow.
- Maintain financial discipline while pursuing long-term revenue growth opportunities.

### 2. Apple – Focus on Revenue Growth and Cash Flow Efficiency

- Explore opportunities to improve revenue growth while maintaining profitability.
- Continue monitoring capital allocation and operating cash flow.
- Evaluate the sustainability of its financial leverage and shareholder capital allocation.

### 3. Microsoft – Sustain Profitability and Investment Efficiency

- Maintain strong operating and net profit margins.
- Monitor capital expenditure efficiency as the business invests for future growth.
- Continue balancing investment requirements with free cash flow generation.

### 4. Overall Business Recommendation

Companies should monitor revenue growth, profitability, free cash flow and balance-sheet leverage together rather than relying on a single financial metric.

A balanced financial performance framework can help identify sustainable growth, investment efficiency and financial risks.

*These recommendations are analytical observations based on historical financial data, not company management guidance or forecasts.*

## Power BI Dashboard

An interactive five-page Power BI dashboard was developed to present the financial performance comparison.

The dashboard includes company and fiscal-year filters, financial KPIs, trend analysis, comparative charts and detailed financial tables.

### 1. Executive Summary

Provides an overview of revenue, profitability, free cash flow and financial leverage.

![Executive Summary](Screenshots/01_Executive_Summary.png)

### 2. Profitability Analysis

Compares gross margin, operating margin, net profitability and operating expense structure.

![Profitability Analysis](Screenshots/02_Profitability.png)

### 3. Cash Flow Analysis

Examines operating cash flow, investing cash flow, financing cash flow, capital expenditure and free cash flow.

![Cash Flow Analysis](Screenshots/03_Cash_Flow.png)

### 4. Balance Sheet Analysis

Compares assets, liabilities, stockholders' equity and liabilities-to-equity trends.

![Balance Sheet Analysis](Screenshots/04_Balance_Sheet.png)

### 5. Data Quality and Audit

Presents source record completeness, analysis-ready records, excluded records and financial reconciliation differences.

![Data Quality Audit](Screenshots/05_Data_Audit.png)

## Project Structure

```text
Company-Financial-Performance-Analysis/
│
├── Data/
│   ├── Raw_Data/
│   └── Cleaned_Data/
│
├── Notebooks/
│   ├── 02_Financial_Data_Extraction_FINAL.ipynb
│   └── 03_Python_EDA.ipynb
│
├── SQL/
│   └── SQL_Analysis_Queries.sql
│
├── Power_BI/
│   └── Company Financial Performance Analysis.pbix
│
├── Screenshots/
│   ├── 01_Executive_Summary.webp
│   ├── 02_Profitability.webp
│   ├── 03_Cash_Flow.webp
│   ├── 04_Balance_Sheet.webp
│   └── 05_Data_Audit.webp
│
├── Business_Insights_and_Recommendations.pdf
│
└── README.md
```

## Conclusion

This project demonstrates an end-to-end financial analytics workflow, transforming publicly available SEC financial data into structured datasets, SQL analysis, Python visualisations and an interactive Power BI dashboard.

By comparing Apple, Microsoft and Alphabet, the project highlights differences in revenue growth, profitability, cash flow generation, capital investment and financial leverage.

It also demonstrates how financial data analytics can be used to identify business performance patterns, communicate findings and develop data-driven recommendations.

## Data Source

### SEC EDGAR – CompanyFacts API

Financial data for this project was collected from the U.S. Securities and Exchange Commission (SEC) EDGAR CompanyFacts API.

**Official API Documentation:** [SEC EDGAR API Documentation](https://www.sec.gov/edgar/sec-api-documentation)

### Company CIK Identifiers and API Links

| Company | Ticker | CIK |
|---|---|---|
| Apple Inc. | AAPL | 0000320193 |
| Microsoft Corporation | MSFT | 0000789019 |
| Alphabet Inc. | GOOGL | 0001652044 |

**Original Financial Data:**

- [Apple – CompanyFacts JSON](https://data.sec.gov/api/xbrl/companyfacts/CIK0000320193.json)
- [Microsoft – CompanyFacts JSON](https://data.sec.gov/api/xbrl/companyfacts/CIK0000789019.json)
- [Alphabet – CompanyFacts JSON](https://data.sec.gov/api/xbrl/companyfacts/CIK0001652044.json)

**Data Format:** JSON  
**API Type:** REST API  
**Financial Reporting Standard:** US-GAAP XBRL

The raw financial data was extracted and processed using Python, stored and analysed using MySQL, and visualised using Power BI.

**Project Category:** Data Analytics | Financial Analysis | SQL | Python | Power BI | Business Intelligence