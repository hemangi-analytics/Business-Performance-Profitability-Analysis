SELECT
    Ticker_Symbol,
    Period_Ending,
    COUNT(*) AS duplicate_count
FROM dbo.fundamentals_staging
GROUP BY Ticker_Symbol, Period_Ending
HAVING COUNT(*) > 1;

SELECT
    Ticker_symbol,
    COUNT(*) AS duplicate_count
FROM dbo.securities_staging
GROUP BY Ticker_symbol
HAVING COUNT(*) > 1;


--cross check of duplication
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Ticker_symbol) AS unique_records
FROM dbo.securities_staging;

SELECT
    COUNT(*) - COUNT(DISTINCT Ticker_symbol)
    AS duplicate_or_null_count
FROM dbo.securities_staging;

SELECT COUNT(*) AS total_records
FROM dbo.fundamentals_staging;

SELECT COUNT(*) AS unique_records
FROM (
    SELECT DISTINCT
        Ticker_Symbol,
        TRY_CONVERT(DATE, Period_Ending, 105) AS Period_Ending
    FROM dbo.fundamentals_staging
) AS unique_data;