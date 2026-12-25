SELECT COUNT(*) AS total_records
FROM dbo.fundamentals_raw;

SELECT COUNT(*) AS total_records
FROM dbo.Securities;

SELECT TOP 10 *
FROM dbo.fundamentals_raw;

SELECT TOP 10 *
FROM  dbo.Securities;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'fundamentals_raw';

SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'fundamentals_raw';