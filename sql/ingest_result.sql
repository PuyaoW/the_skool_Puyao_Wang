DROP TABLE IF EXISTS result_tabell3;
DROP TABLE IF EXISTS result_tabell4;

CREATE TABLE 
    IF NOT EXISTS result_tabell3 AS (
SELECT
	*
FROM
	read_xlsx('data/resultat-ansokningsomgang-2025.xlsx', sheet = 'Tabell 3', range = 'A7:AB1191', header = true));



CREATE TABLE 
    IF NOT EXISTS result_tabell4 AS (
SELECT
	*
FROM
	read_xlsx('data/resultat-ansokningsomgang-2025.xlsx', sheet = 'Tabell 4', range = 'A7:I843', header = true));