CREATE DATABASE attribution_project;
USE attribution_project;
SELECT COUNT(*) AS total_rows
FROM multi_touch_attribution_cleaned;
SELECT *
FROM multi_touch_attribution_cleaned
LIMIT 5;
SELECT DISTINCT `Conversion`
FROM multi_touch_attribution_cleaned;
SELECT
    `User ID`,
    COUNT(*) AS touchpoints
FROM multi_touch_attribution_cleaned
GROUP BY `User ID`
ORDER BY touchpoints DESC
LIMIT 10;
SELECT
    `User ID`,
    `Timestamp`,
    `Channel`,
    ROW_NUMBER() OVER(
        PARTITION BY `User ID`
        ORDER BY `Timestamp`
    ) AS journey_step
FROM multi_touch_attribution_cleaned;
WITH first_touch AS (
    SELECT
        `User ID`,
        `Channel`,
        ROW_NUMBER() OVER(
            PARTITION BY `User ID`
            ORDER BY `Timestamp`
        ) AS rn
    FROM multi_touch_attribution_cleaned
)

SELECT
    `Channel`,
    COUNT(*) AS conversions
FROM first_touch ft
JOIN (
    SELECT DISTINCT `User ID`
    FROM multi_touch_attribution_cleaned
    WHERE `Conversion` = 'Yes'
) c
ON ft.`User ID` = c.`User ID`
WHERE rn = 1
GROUP BY `Channel`
ORDER BY conversions DESC;
WITH last_touch AS (
    SELECT
        `User ID`,
        `Channel`,
        ROW_NUMBER() OVER(
            PARTITION BY `User ID`
            ORDER BY `Timestamp` DESC
        ) AS rn
    FROM multi_touch_attribution_cleaned
)

SELECT
    `Channel`,
    COUNT(*) AS conversions
FROM last_touch lt
JOIN (
    SELECT DISTINCT `User ID`
    FROM multi_touch_attribution_cleaned
    WHERE `Conversion` = 'Yes'
) c
ON lt.`User ID` = c.`User ID`
WHERE rn = 1
GROUP BY `Channel`
ORDER BY conversions DESC;
SELECT
    COUNT(DISTINCT `User ID`) AS unique_users
FROM multi_touch_attribution_cleaned;
SELECT
    `User ID`,
    COUNT(*) AS touchpoints
FROM multi_touch_attribution_cleaned
GROUP BY `User ID`
ORDER BY touchpoints DESC
LIMIT 10;
SELECT
    `User ID`,
    `Timestamp`,
    `Channel`,
    ROW_NUMBER() OVER(
        PARTITION BY `User ID`
        ORDER BY `Timestamp`
    ) AS journey_step
FROM multi_touch_attribution_cleaned;
WITH first_touch AS (
    SELECT
        `User ID`,
        `Channel`,
        ROW_NUMBER() OVER(
            PARTITION BY `User ID`
            ORDER BY `Timestamp`
        ) AS rn
    FROM multi_touch_attribution_cleaned
)

SELECT
    `Channel`,
    COUNT(*) AS conversions
FROM first_touch ft
JOIN (
    SELECT DISTINCT `User ID`
    FROM multi_touch_attribution_cleaned
    WHERE `Conversion` = 'Yes'
) c
ON ft.`User ID` = c.`User ID`
WHERE rn = 1
GROUP BY `Channel`
ORDER BY conversions DESC;
WITH last_touch AS (
    SELECT
        `User ID`,
        `Channel`,
        ROW_NUMBER() OVER(
            PARTITION BY `User ID`
            ORDER BY `Timestamp` DESC
        ) AS rn
    FROM multi_touch_attribution_cleaned
)

SELECT
    `Channel`,
    COUNT(*) AS conversions
FROM last_touch lt
JOIN (
    SELECT DISTINCT `User ID`
    FROM multi_touch_attribution_cleaned
    WHERE `Conversion` = 'Yes'
) c
ON lt.`User ID` = c.`User ID`
WHERE rn = 1
GROUP BY `Channel`
ORDER BY conversions DESC;