SELECT
    SUM(CASE WHEN Total_Revenue < 0
        THEN 1 ELSE 0 END) AS Negative_Revenue,

    SUM(CASE WHEN Total_Revenue = 0
        THEN 1 ELSE 0 END) AS Zero_Revenue,

    SUM(CASE WHEN Cost_of_Revenue < 0
        THEN 1 ELSE 0 END) AS Negative_Cost,

    SUM(CASE WHEN Gross_Profit < 0
        THEN 1 ELSE 0 END) AS Negative_Gross_Profit,

    SUM(CASE WHEN Operating_Income < 0
        THEN 1 ELSE 0 END) AS Negative_Operating_Income,

    SUM(CASE WHEN Net_Income < 0
        THEN 1 ELSE 0 END) AS Negative_Net_Income

FROM dbo.fundamentals_cleaned;


SELECT
    Ticker_Symbol,
    Reporting_Year,
    Total_Revenue,
    Cost_of_Revenue,
    Gross_Profit,

    Total_Revenue - Cost_of_Revenue
        AS Calculated_Gross_Profit,

    Gross_Profit - (Total_Revenue - Cost_of_Revenue)
        AS Difference

FROM dbo.fundamentals_cleaned

WHERE ABS(
    Gross_Profit - (Total_Revenue - Cost_of_Revenue)
) > 1;


