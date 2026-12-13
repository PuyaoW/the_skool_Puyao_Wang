--I tabell 3, för utbildningar med utbildningsomgångar som är avsedda att bedrivas i flera kommuner samtidigt visas län som “Flera kommuner”. 
--Använd data i tabell 4 för att ta med information om Beslut, Län och Kommun för alla ansökningar i tabell 3.

mix_tabell = duckdb.sql(r"""
    SELECT
        t3."Diarienummer",
        t3."Utbildningsnamn",
        COALESCE(t4."Beslut", t3."Beslut") AS "Beslut",
        COALESCE(t4."Län", t3."Län") AS "Län",
        COALESCE(t4."Kommun", t3."Kommun") AS "Kommun"
    FROM df_tabell3 AS t3
    LEFT JOIN df_tabell4 AS t4
        ON t3."Diarienummer" = t4."Diarienummer"
       AND t3."Län" = 'Flera kommuner'
    ORDER BY t3."Diarienummer", "Län", "Kommun";
""").df()


--1. Får ansökningar samma beslut i alla kommuner om de involverar flera kommuner?
WITH per_ansokan AS (
    SELECT
        a."Diarienummer",
        COUNT(DISTINCT a."Beslut") AS antal_olika_beslut,
        COUNT(*) FILTER (WHERE a."Beslut" IS NULL) AS saknade_beslut
    FROM mix_tabell AS a
    JOIN df_tabell3 AS t USING ("Diarienummer")
    WHERE t."Län" = 'Flera kommuner'
    GROUP BY a."Diarienummer"
)
SELECT
    COUNT(*) AS antal_flerkommunansokningar,
    COUNT(*) FILTER (
        WHERE antal_olika_beslut > 1
    ) AS antal_med_olika_beslut,
    COUNT(*) FILTER (
        WHERE saknade_beslut > 0
    ) AS antal_med_saknade_beslut
FROM per_ansokan;


--2. Hur många ansökningar omfattar flera kommuner? 
SELECT COUNT(DISTINCT "Diarienummer") AS antal_flerkommunansokningar
FROM df_tabell3
WHERE "Län" = 'Flera kommuner';


--3. Vilken utbildningsanordnare är verksamma i flest kommuner?
WITH per_anordnare AS (
    SELECT
        t."Utbildningsanordnare administrativ enhet" AS anordnare,
        COUNT(DISTINCT (a."Län", a."Kommun")) AS antal_kommuner
    FROM mix_tabell AS a
    JOIN df_tabell3 AS t USING ("Diarienummer")
    WHERE t."Utbildningsanordnare administrativ enhet" IS NOT NULL
      AND a."Län" IS NOT NULL
      AND a."Kommun" IS NOT NULL
      AND TRIM(a."Kommun") NOT IN ('', 'Flera kommuner')
    GROUP BY 1
)
SELECT anordnare, antal_kommuner
FROM per_anordnare
WHERE antal_kommuner = (SELECT MAX(antal_kommuner) FROM per_anordnare)
ORDER BY anordnare;