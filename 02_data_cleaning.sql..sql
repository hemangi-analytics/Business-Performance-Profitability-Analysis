USE business_performance;

SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year,
    Total_Revenue,
    Cost_of_Revenue,
    Gross_Profit,
    Gross_Margin,
    Sales_General_and_Admin,
    Research_and_Development,
    Other_Operating_Items,
    Operating_Income,
    Operating_Margin,
    Interest_Expense,
    Income_Tax,
    Net_Income,
    Profit_Margin
INTO dbo.fundamentals_staging
FROM dbo.fundamentals_raw;

SELECT TOP 10 *
FROM dbo.fundamentals_staging;

SELECT COUNT(*) AS total_records
FROM dbo.fundamentals_staging;

SELECT
    Ticker_symbol,
    Security,
    GICS_Sector,
    GICS_Sub_Industry
INTO dbo.securities_staging
FROM dbo.securities;

    SELECT *
    FROM dbo.fundamentals_staging
    WHERE Total_Revenue IS NULL
       OR TRIM(Total_Revenue) = ''
       OR TRIM(Total_Revenue) = 'NaN';

SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN Ticker_Symbol IS NULL
        OR TRIM(Ticker_Symbol) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_ticker,

    SUM(CASE WHEN Period_Ending IS NULL
        OR TRIM(Period_Ending) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_period_ending,

    SUM(CASE WHEN For_Year IS NULL
        OR TRIM(For_Year) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_year,

    SUM(CASE WHEN Total_Revenue IS NULL
        OR TRIM(Total_Revenue) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_revenue,

    SUM(CASE WHEN Cost_of_Revenue IS NULL
        OR TRIM(Cost_of_Revenue) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_cost_of_revenue,

    SUM(CASE WHEN Gross_Profit IS NULL
        OR TRIM(Gross_Profit) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_gross_profit,

    SUM(CASE WHEN Gross_Margin IS NULL
        OR TRIM(Gross_Margin) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_gross_margin,

    SUM(CASE WHEN Sales_General_and_Admin IS NULL
        OR TRIM(Sales_General_and_Admin) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_sga,

    SUM(CASE WHEN Research_and_Development IS NULL
        OR TRIM(Research_and_Development) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_rd,

    SUM(CASE WHEN Other_Operating_Items IS NULL
        OR TRIM(Other_Operating_Items) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_other_operating_items,

    SUM(CASE WHEN Operating_Income IS NULL
        OR TRIM(Operating_Income) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_operating_income,

    SUM(CASE WHEN Operating_Margin IS NULL
        OR TRIM(Operating_Margin) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_operating_margin,

    SUM(CASE WHEN Interest_Expense IS NULL
        OR TRIM(Interest_Expense) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_interest_expense,

    SUM(CASE WHEN Income_Tax IS NULL
        OR TRIM(Income_Tax) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_income_tax,

    SUM(CASE WHEN Net_Income IS NULL
        OR TRIM(Net_Income) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_net_income,

    SUM(CASE WHEN Profit_Margin IS NULL
        OR TRIM(Profit_Margin) IN ('', 'NaN')
        THEN 1 ELSE 0 END) AS missing_profit_margin

FROM dbo.fundamentals_staging;

SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year
FROM dbo.fundamentals_staging
WHERE For_Year IS NULL
   OR TRIM(For_Year) IN ('', 'NaN');


   SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year,
    YEAR(TRY_CAST(Period_Ending AS DATE)) AS extracted_year
FROM dbo.fundamentals_staging;

SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year,
    YEAR(TRY_CAST(Period_Ending AS DATE)) AS extracted_year
FROM dbo.fundamentals_staging
WHERE TRY_CAST(For_Year AS FLOAT) IS NOT NULL
AND TRY_CAST(For_Year AS FLOAT) 
    <> YEAR(TRY_CAST(Period_Ending AS DATE));

    SELECT Ticker_Symbol, Period_Ending
FROM dbo.fundamentals_staging
WHERE TRY_CAST(Period_Ending AS DATE) IS NULL;


SELECT TOP 20 Period_Ending
FROM dbo.fundamentals_staging;

SELECT TOP 20
    Period_Ending,
    TRY_CAST(Period_Ending AS DATE) AS converted_date
FROM dbo.fundamentals_staging
WHERE TRY_CAST(Period_Ending AS DATE) IS NULL;

SELECT
    Period_Ending,
    TRY_CONVERT(DATE, Period_Ending, 105) AS converted_date
FROM dbo.fundamentals_staging;

SELECT COUNT(*) AS invalid_dates
FROM dbo.fundamentals_staging
WHERE TRY_CONVERT(DATE, Period_Ending, 105) IS NULL;

SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year,
    YEAR(TRY_CONVERT(DATE, Period_Ending, 105))
        AS extracted_year
FROM dbo.fundamentals_staging;

SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year,
     month(TRY_CONVERT(DATE, Period_Ending, 105)) as months,
    YEAR(TRY_CONVERT(DATE, Period_Ending, 105))
        AS extracted_year
FROM dbo.fundamentals_staging
WHERE TRY_CAST(For_Year AS FLOAT) IS NOT NULL
AND TRY_CAST(For_Year AS FLOAT)
    <> YEAR(TRY_CONVERT(DATE, Period_Ending, 105));


    SELECT COUNT(*) AS mismatched_years
FROM dbo.fundamentals_staging
WHERE TRY_CAST(For_Year AS FLOAT) IS NOT NULL
AND TRY_CAST(For_Year AS FLOAT)
    <> YEAR(TRY_CONVERT(DATE, Period_Ending, 105));


    --Create a new column for year anlysis
    ALTER TABLE dbo.fundamentals_staging
ADD Reporting_Year INT;

UPDATE dbo.fundamentals_staging
SET Reporting_Year =
    YEAR(TRY_CONVERT(DATE, Period_Ending, 105));

SELECT
    Ticker_Symbol,
    Period_Ending,
    For_Year,
    Reporting_Year
FROM dbo.fundamentals_staging;

SELECT COUNT(*) AS missing_reporting_year
FROM dbo.fundamentals_staging
WHERE Reporting_Year IS NULL;