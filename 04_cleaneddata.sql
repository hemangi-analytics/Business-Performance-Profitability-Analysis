SELECT
    TRIM(Ticker_Symbol) AS Ticker_Symbol,

    TRY_CONVERT(DATE, Period_Ending, 105) AS Period_Ending,

    Reporting_Year,

    -- Revenue and profitability

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Total_Revenue),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Total_Revenue))
    ) AS Total_Revenue,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Cost_of_Revenue),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Cost_of_Revenue))
    ) AS Cost_of_Revenue,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Gross_Profit),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Gross_Profit))
    ) AS Gross_Profit,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Operating_Income),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Operating_Income))
    ) AS Operating_Income,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Net_Income),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Net_Income))
    ) AS Net_Income,

    -- Expenses

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Sales_General_and_Admin),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Sales_General_and_Admin))
    ) AS Sales_General_and_Admin,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Research_and_Development),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Research_and_Development))
    ) AS Research_and_Development,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Other_Operating_Items),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Other_Operating_Items))
    ) AS Other_Operating_Items,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Interest_Expense),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Interest_Expense))
    ) AS Interest_Expense,

    COALESCE(
        TRY_CONVERT(DECIMAL(38,4), Income_Tax),
        TRY_CONVERT(DECIMAL(38,4),
            TRY_CONVERT(FLOAT, Income_Tax))
    ) AS Income_Tax,

    -- Profit margins

    COALESCE(
        TRY_CONVERT(DECIMAL(18,6), Gross_Margin),
        TRY_CONVERT(DECIMAL(18,6),
            TRY_CONVERT(FLOAT, Gross_Margin))
    ) AS Gross_Margin,

    COALESCE(
        TRY_CONVERT(DECIMAL(18,6), Operating_Margin),
        TRY_CONVERT(DECIMAL(18,6),
            TRY_CONVERT(FLOAT, Operating_Margin))
    ) AS Operating_Margin,

    COALESCE(
        TRY_CONVERT(DECIMAL(18,6), Profit_Margin),
        TRY_CONVERT(DECIMAL(18,6),
            TRY_CONVERT(FLOAT, Profit_Margin))
    ) AS Profit_Margin

INTO dbo.fundamentals_cleaned
FROM dbo.fundamentals_staging;

SELECT
    TRIM(Ticker_symbol) AS Ticker_Symbol,
    TRIM(Security) AS Company_Name,
    TRIM(GICS_Sector) AS Sector,
    TRIM(GICS_Sub_Industry) AS Industry

INTO dbo.securities_cleaned
FROM dbo.securities_staging;

SELECT TOP 10 *
FROM dbo.fundamentals_cleaned;

SELECT TOP 10 *
FROM dbo.securities_cleaned;

SELECT 'Fundamentals Staging' AS Table_Name,
       COUNT(*) AS Total_Rows
FROM dbo.fundamentals_staging

UNION ALL

SELECT 'Fundamentals Cleaned',
       COUNT(*)
FROM dbo.fundamentals_cleaned

UNION ALL

SELECT 'Securities Staging',
       COUNT(*)
FROM dbo.securities_staging

UNION ALL

SELECT 'Securities Cleaned',
       COUNT(*)
FROM dbo.securities_cleaned;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME IN (
    'fundamentals_cleaned',
    'securities_cleaned'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;


SELECT DISTINCT f.Ticker_Symbol
FROM dbo.fundamentals_cleaned AS f
LEFT JOIN dbo.securities_cleaned AS s
    ON f.Ticker_Symbol = s.Ticker_Symbol
WHERE s.Ticker_Symbol IS NULL;