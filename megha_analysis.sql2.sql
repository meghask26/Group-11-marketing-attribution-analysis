SELECT
    channel,
    COUNT(*) AS Total_Interactions,
    SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) AS Total_Conversions
FROM web_analytics_data
GROUP BY channel;

SELECT
    channel,
    COUNT(*) AS Total_Interactions,
    SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) AS Total_Conversions,
    ROUND(
        SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Conversion_Rate
FROM web_analytics_data
GROUP BY channel
ORDER BY Conversion_Rate DESC;

SELECT
    campaign,
    COUNT(*) AS Total_Interactions,
    SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) AS Total_Conversions,
    ROUND(
        SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Conversion_Rate
FROM web_analytics_data
GROUP BY campaign
ORDER BY Conversion_Rate DESC;

SELECT
    DATE(timestamp) AS Date,
    COUNT(*) AS Total_Interactions,
    SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) AS Total_Conversions
FROM web_analytics_data
GROUP BY DATE(timestamp)
ORDER BY Date;

SELECT
    COUNT(*) AS Total_Interactions,
    SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) AS Total_Conversions,
    ROUND(
        SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Overall_Conversion_Rate
FROM web_analytics_data;

SELECT
    channel,
    ROUND(
        SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Conversion_Rate
FROM web_analytics_data
GROUP BY channel
ORDER BY Conversion_Rate DESC
LIMIT 1;

SELECT
    channel,
    ROUND(
        SUM(CASE WHEN conversion='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Conversion_Rate
FROM web_analytics_data
GROUP BY channel
ORDER BY Conversion_Rate ASC
LIMIT 1;

Week3 KPI Calculations

SELECT SUM(Spend) AS Total_Spend
FROM "multi_touch_attribution_data_week3 (1)";

-- Cost Per Click (CPC)

SELECT
ROUND(SUM(Spend) * 1.0 / SUM(Clicks), 2) AS CPC
FROM "multi_touch_attribution_data_week3 (1)";