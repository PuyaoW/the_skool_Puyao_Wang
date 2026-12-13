
 --a) Antal ansökningar per utbildningsområde, sorterat på flest ansökningar
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal
FROM df_tabell3
GROUP BY "Utbildningsområde"
ORDER BY antal DESC;



--b) Antal BEVILJADE ansökningar per utbildningsområde
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal
FROM df_tabell3
WHERE "Beslut" = 'Beviljad'
GROUP BY "Utbildningsområde"
ORDER BY antal DESC;


--c) Antal AVSLAGNA ansökningar per utbildningsområde
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal
FROM df_tabell3
WHERE "Beslut" = 'Avslag'
GROUP BY "Utbildningsområde"
ORDER BY antal DESC;

--d) Antal BEVILJADE ansökningar per utbildningsnamn inom Data/IT
SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal
FROM df_tabell3
WHERE "Beslut" = 'Beviljad' AND
  "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal DESC;

--e) Antal AVSLAGNA ansökningar per utbildningsnamn inom Data/IT
SELECT
    "Utbildningsnamn",
    COUNT(*) AS antal
FROM df_tabell3
WHERE "Beslut" = 'Avslag' AND
    "Utbildningsområde" = 'Data/IT'
GROUP BY "Utbildningsnamn"
ORDER BY antal DESC;


--f) Antal BEVILJADE ansökningar per utbildningsanordnare administrativ enhet & utbildningsnamn, inom Data/IT
SELECT
    "utbildningsnamn",
    "Utbildningsanordnare administrativ enhet",
    COUNT(*) AS antal
FROM df_tabell3
WHERE "Beslut" = 'Beviljad' AND
     "Utbildningsområde" = 'Data/IT'
GROUP BY "utbildningsnamn", "Utbildningsanordnare administrativ enhet",
ORDER BY antal DESC;

--g) Topp 5 län efter antal beviljade ansökningar
SELECT
    "län",
    COUNT(*) AS antal
FROM df_tabell3
WHERE "Beslut" = 'Beviljad'
 AND TRIM("Län") <> 'Flera kommuner'
GROUP BY "län"
ORDER BY antal DESC
LIMIT 5;

--h) Andel distans och andel bundna utbildningar inom respektive utbildingsområde
SELECT
    "Utbildningsområde",
    COUNT(*) AS antal_totalt,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE "Studieform" = 'Distans')
        / COUNT(*), 2
    ) AS distans_pct,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE "Studieform" = 'Bunden')
        / COUNT(*), 2
    ) AS bunden_pct
FROM df_tabell3
GROUP BY "Utbildningsområde"
ORDER BY antal_totalt;

--i) Antal utbildningar som innehåller ordet AI
SELECT COUNT(*) AS antal
FROM df_tabell3
WHERE regexp_matches("Utbildningsnamn", '\\bAI\\b', 'i');