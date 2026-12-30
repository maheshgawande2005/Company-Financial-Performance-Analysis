/*
============================================================
PROJECT: Company Financial Performance Analysis
COMPANIES: Apple, Microsoft, Alphabet
DATABASE: company_financial_analysis
SOURCE: SEC EDGAR CompanyFacts API
TOOLS: MySQL
============================================================

TABLES:
1. annual_financials
2. financial_data_long

PURPOSE:
Comparative financial analysis, revenue growth,
profitability, cash flow, capital expenditure,
free cash flow, balance sheet and data validation.
*/


-- ==========================================================
-- 1. DATABASE AND TABLE OVERVIEW
-- ==========================================================

USE company_financial_analysis;

-- List available tables
SHOW TABLES;

-- View annual financial table structure
DESCRIBE annual_financials;

-- View long-format financial table structure
DESCRIBE financial_data_long;

-- Total annual financial records
SELECT COUNT(*) AS Total_Annual_Records
FROM annual_financials;

-- Total long-format financial records
SELECT COUNT(*) AS Total_Long_Records
FROM financial_data_long;


-- ==========================================================
-- 2. COMPANY-WISE DATA SUMMARY
-- ==========================================================

SELECT
    Company,
    COUNT(*) AS Total_Records,
    MIN(Fiscal_Year) AS First_Fiscal_Year,
    MAX(Fiscal_Year) AS Last_Fiscal_Year
FROM annual_financials
GROUP BY Company
ORDER BY Company;


-- ==========================================================
-- 3. ANNUAL REVENUE ANALYSIS
-- ==========================================================

-- Revenue by company and fiscal year

SELECT
    Company,
    Fiscal_Year,
    Revenue
FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Total revenue by company

SELECT
    Company,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM annual_financials
GROUP BY Company
ORDER BY Total_Revenue DESC;


-- Average annual revenue by company

SELECT
    Company,
    ROUND(AVG(Revenue), 2) AS Average_Revenue
FROM annual_financials
GROUP BY Company
ORDER BY Average_Revenue DESC;


-- ==========================================================
-- 4. YEAR-OVER-YEAR REVENUE GROWTH
-- ==========================================================

WITH Revenue_Analysis AS (
    SELECT
        Company,
        Fiscal_Year,
        Revenue,
        LAG(Revenue) OVER (
            PARTITION BY Company
            ORDER BY Fiscal_Year
        ) AS Previous_Year_Revenue
    FROM annual_financials
)
SELECT
    Company,
    Fiscal_Year,
    Revenue,
    Previous_Year_Revenue,
    ROUND(
        (Revenue - Previous_Year_Revenue)
        / NULLIF(Previous_Year_Revenue, 0) * 100,
        2
    ) AS Revenue_Growth_Percentage
FROM Revenue_Analysis
ORDER BY Company, Fiscal_Year;


-- Average revenue growth by company

WITH Revenue_Analysis AS (
    SELECT
        Company,
        Fiscal_Year,
        Revenue,
        LAG(Revenue) OVER (
            PARTITION BY Company
            ORDER BY Fiscal_Year
        ) AS Previous_Year_Revenue
    FROM annual_financials
),
Growth_Calculation AS (
    SELECT
        Company,
        ROUND(
            (Revenue - Previous_Year_Revenue)
            / NULLIF(Previous_Year_Revenue, 0) * 100,
            2
        ) AS Revenue_Growth_Percentage
    FROM Revenue_Analysis
)
SELECT
    Company,
    ROUND(AVG(Revenue_Growth_Percentage), 2)
        AS Average_Revenue_Growth
FROM Growth_Calculation
GROUP BY Company
ORDER BY Average_Revenue_Growth DESC;


-- ==========================================================
-- 5. PROFITABILITY ANALYSIS
-- ==========================================================

-- Calculate gross, operating and net profit margins

SELECT
    Company,
    Fiscal_Year,
    Revenue,
    Gross_Profit,
    Operating_Income,
    Net_Income,

    ROUND(
        Gross_Profit / NULLIF(Revenue, 0) * 100,
        2
    ) AS Gross_Margin_Percentage,

    ROUND(
        Operating_Income / NULLIF(Revenue, 0) * 100,
        2
    ) AS Operating_Margin_Percentage,

    ROUND(
        Net_Income / NULLIF(Revenue, 0) * 100,
        2
    ) AS Net_Profit_Margin_Percentage

FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Average profitability by company

SELECT
    Company,

    ROUND(AVG(
        Gross_Profit / NULLIF(Revenue, 0) * 100
    ), 2) AS Average_Gross_Margin,

    ROUND(AVG(
        Operating_Income / NULLIF(Revenue, 0) * 100
    ), 2) AS Average_Operating_Margin,

    ROUND(AVG(
        Net_Income / NULLIF(Revenue, 0) * 100
    ), 2) AS Average_Net_Profit_Margin

FROM annual_financials
GROUP BY Company
ORDER BY Average_Operating_Margin DESC;


-- ==========================================================
-- 6. CASH FLOW ANALYSIS
-- ==========================================================

-- Operating cash flow by company and year

SELECT
    Company,
    Fiscal_Year,
    Operating_Cash_Flow
FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Average operating cash flow by company

SELECT
    Company,
    ROUND(AVG(Operating_Cash_Flow), 2)
        AS Average_Operating_Cash_Flow
FROM annual_financials
GROUP BY Company
ORDER BY Average_Operating_Cash_Flow DESC;


-- ==========================================================
-- 7. CAPITAL EXPENDITURE ANALYSIS
-- ==========================================================

-- Capital expenditure by company and year

SELECT
    Company,
    Fiscal_Year,
    Capital_Expenditure
FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Capital expenditure as a percentage of revenue

SELECT
    Company,
    Fiscal_Year,
    Revenue,
    Capital_Expenditure,

    ROUND(
        Capital_Expenditure / NULLIF(Revenue, 0) * 100,
        2
    ) AS CapEx_Percentage_of_Revenue

FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Average CapEx percentage by company

SELECT
    Company,
    ROUND(
        AVG(
            Capital_Expenditure / NULLIF(Revenue, 0) * 100
        ),
        2
    ) AS Average_CapEx_Percentage
FROM annual_financials
GROUP BY Company
ORDER BY Average_CapEx_Percentage DESC;


-- ==========================================================
-- 8. FREE CASH FLOW ANALYSIS
-- ==========================================================

-- Free cash flow by company and year

SELECT
    Company,
    Fiscal_Year,
    Operating_Cash_Flow,
    Capital_Expenditure,
    Free_Cash_Flow
FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Calculate free cash flow margin

SELECT
    Company,
    Fiscal_Year,
    Revenue,
    Free_Cash_Flow,

    ROUND(
        Free_Cash_Flow / NULLIF(Revenue, 0) * 100,
        2
    ) AS FCF_Margin_Percentage

FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Average free cash flow and FCF margin

SELECT
    Company,
    ROUND(AVG(Free_Cash_Flow), 2)
        AS Average_Free_Cash_Flow,

    ROUND(
        AVG(
            Free_Cash_Flow / NULLIF(Revenue, 0) * 100
        ),
        2
    ) AS Average_FCF_Margin

FROM annual_financials
GROUP BY Company
ORDER BY Average_FCF_Margin DESC;


-- ==========================================================
-- 9. BALANCE SHEET ANALYSIS
-- ==========================================================

SELECT
    Company,
    Fiscal_Year,
    Total_Assets,
    Total_Liabilities,
    Stockholders_Equity,

    ROUND(
        Total_Liabilities /
        NULLIF(Stockholders_Equity, 0),
        2
    ) AS Liabilities_to_Equity_Ratio

FROM annual_financials
ORDER BY Company, Fiscal_Year;


-- Average balance sheet metrics by company

SELECT
    Company,
    ROUND(AVG(Total_Assets), 2) AS Average_Assets,
    ROUND(AVG(Total_Liabilities), 2) AS Average_Liabilities,
    ROUND(AVG(Stockholders_Equity), 2) AS Average_Equity,

    ROUND(
        AVG(
            Total_Liabilities /
            NULLIF(Stockholders_Equity, 0)
        ),
        2
    ) AS Average_Liabilities_to_Equity

FROM annual_financials
GROUP BY Company
ORDER BY Average_Liabilities_to_Equity;


-- ==========================================================
-- 10. COMPARATIVE FINANCIAL PERFORMANCE
-- ==========================================================

SELECT
    Company,

    ROUND(AVG(Revenue), 2) AS Average_Revenue,

    ROUND(
        AVG(
            Operating_Cash_Flow
        ), 2
    ) AS Average_Operating_Cash_Flow,

    ROUND(
        AVG(
            Free_Cash_Flow
        ), 2
    ) AS Average_Free_Cash_Flow,

    ROUND(
        AVG(
            Operating_Income / NULLIF(Revenue, 0) * 100
        ), 2
    ) AS Average_Operating_Margin,

    ROUND(
        AVG(
            Net_Income / NULLIF(Revenue, 0) * 100
        ), 2
    ) AS Average_Net_Profit_Margin

FROM annual_financials
GROUP BY Company
ORDER BY Average_Revenue DESC;


-- ==========================================================
-- 11. DATA QUALITY AND VALIDATION
-- ==========================================================

-- Check missing important financial values

SELECT
    Company,

    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END)
        AS Missing_Revenue,

    SUM(CASE WHEN Net_Income IS NULL THEN 1 ELSE 0 END)
        AS Missing_Net_Income,

    SUM(CASE WHEN Operating_Cash_Flow IS NULL THEN 1 ELSE 0 END)
        AS Missing_Operating_Cash_Flow,

    SUM(CASE WHEN Capital_Expenditure IS NULL THEN 1 ELSE 0 END)
        AS Missing_CapEx,

    SUM(CASE WHEN Free_Cash_Flow IS NULL THEN 1 ELSE 0 END)
        AS Missing_FCF

FROM annual_financials
GROUP BY Company;


-- Check duplicate company and fiscal-year combinations

SELECT
    Company,
    Fiscal_Year,
    COUNT(*) AS Duplicate_Count
FROM annual_financials
GROUP BY Company, Fiscal_Year
HAVING COUNT(*) > 1;


-- Validate free cash flow calculation

SELECT
    Company,
    Fiscal_Year,
    Operating_Cash_Flow,
    Capital_Expenditure,
    Free_Cash_Flow,

    ROUND(
        Operating_Cash_Flow - Capital_Expenditure,
        2
    ) AS Calculated_FCF,

    ROUND(
        Free_Cash_Flow -
        (Operating_Cash_Flow - Capital_Expenditure),
        2
    ) AS FCF_Difference

FROM annual_financials
WHERE Operating_Cash_Flow IS NOT NULL
  AND Capital_Expenditure IS NOT NULL
  AND Free_Cash_Flow IS NOT NULL
ORDER BY Company, Fiscal_Year;


-- Check long-format records by company

SELECT
    Company,
    COUNT(*) AS Total_Metric_Records,
    COUNT(DISTINCT Metric) AS Unique_Metrics
FROM financial_data_long
GROUP BY Company
ORDER BY Company;


-- ==========================================================
-- END OF SQL ANALYSIS
-- ==========================================================