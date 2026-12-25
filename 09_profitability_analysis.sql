
--Year-wise profitability trend
SELECT
    Reporting_Year,
    COUNT(DISTINCT Ticker_Symbol) AS Total_Companies,
    SUM(Total_Revenue) AS Total_Revenue,
    SUM(Gross_Profit) AS Total_Gross_Profit,
    SUM(Operating_Income) AS Total_Operating_Income,
    SUM(Net_Income) AS Total_Net_Income,

    ROUND(AVG(Gross_Margin), 2) AS Avg_Gross_Margin,
    ROUND(AVG(Operating_Margin), 2) AS Avg_Operating_Margin,
    ROUND(AVG(Net_Profit_Margin), 2) AS Avg_Net_Margin

FROM dbo.vw_business_performance
GROUP BY Reporting_Year
ORDER BY Reporting_Year;


--Sector-wise profitability
SELECT
    Sector,
    COUNT(DISTINCT Ticker_Symbol) AS Total_Companies,
    SUM(Total_Revenue) AS Total_Revenue,
    SUM(Net_Income) AS Total_Net_Income,

    ROUND(AVG(Gross_Margin), 2) AS Avg_Gross_Margin,
    ROUND(AVG(Operating_Margin), 2) AS Avg_Operating_Margin,
    ROUND(AVG(Net_Profit_Margin), 2) AS Avg_Net_Margin

FROM dbo.vw_business_performance
GROUP BY Sector
ORDER BY Avg_Net_Margin DESC;

--. High-revenue but low-profit companies

;WITH sector_benchmark AS (
    SELECT *,
        AVG(Total_Revenue) OVER (
            PARTITION BY Sector, Reporting_Year
        ) AS Sector_Avg_Revenue,

        AVG(Net_Profit_Margin) OVER (
            PARTITION BY Sector, Reporting_Year
        ) AS Sector_Avg_Margin

    FROM dbo.vw_business_performance
)
SELECT
    Company_Name,
    Sector,
    Reporting_Year,
    Total_Revenue,
    Net_Income,
    Net_Profit_Margin,
    Sector_Avg_Margin,

    ROUND(
        Sector_Avg_Margin - Net_Profit_Margin, 2
    ) AS Margin_Gap

FROM sector_benchmark
WHERE Total_Revenue > Sector_Avg_Revenue
  AND Net_Profit_Margin < Sector_Avg_Margin

ORDER BY Margin_Gap DESC;

--. Identify consistently loss-making companies
SELECT
    Ticker_Symbol,
    Company_Name,
    Sector,
    COUNT(*) AS Total_Periods,

    SUM(CASE WHEN Net_Income < 0
        THEN 1 ELSE 0 END) AS Loss_Making_Periods,

    ROUND(
        SUM(CASE WHEN Net_Income < 0
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Loss_Period_Pct,

    SUM(Net_Income) AS Cumulative_Net_Income

FROM dbo.vw_business_performance
GROUP BY Ticker_Symbol, Company_Name, Sector

HAVING SUM(CASE WHEN Net_Income < 0
           THEN 1 ELSE 0 END) >= 2

ORDER BY Loss_Period_Pct DESC,
         Cumulative_Net_Income ASC;