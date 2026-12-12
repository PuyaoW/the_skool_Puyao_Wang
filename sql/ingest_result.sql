CREATE TABLE
    IF NOT EXISTS result AS (
SELECT
	*
FROM
	read_xlsx('data/result-ansokningsomgang-2025.xlsx'));