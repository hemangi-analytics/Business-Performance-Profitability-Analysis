CREATE OR ALTER VIEW dbo.vw_business_performance AS

SELECT
    f.Ticker_Symbol,
    s.Company_Name,
    s.Sector,
    s.Industry,

    f.Period_Ending,
    f.Reporting_Year,

    -- Revenue and profitability
    f.Total_Revenue,
    f.Cost_of_Revenue,
    f.Gross_Profit,
    f.Operating_Income,
    f.Net_Income,

    -- Expenses
    f.Sales_General_and_Admin,
    f.Research_and_Development,
    f.Other_Operating_Items,
    f.Interest_Expense,
    f.Income_Tax,

    -- Standardized profit margins
    f.Calculated_Gross_Margin AS Gross_Margin,
    f.Calculated_Operating_Margin AS Operating_Margin,
    f.Calculated_Net_Margin AS Net_Profit_Margin

FROM dbo.fundamentals_cleaned AS f

LEFT JOIN dbo.securities_cleaned AS s
    ON f.Ticker_Symbol = s.Ticker_Symbol;


    SELECT TOP 20 *
FROM dbo.vw_business_performance;


SELECT COUNT(*) AS Fundamentals_Count
FROM dbo.fundamentals_cleaned;

SELECT COUNT(*) AS View_Count
FROM dbo.vw_business_performance;

SELECT *
FROM dbo.vw_business_performance
WHERE Company_Name IS NULL
   OR Sector IS NULL
   OR Industry IS NULL;