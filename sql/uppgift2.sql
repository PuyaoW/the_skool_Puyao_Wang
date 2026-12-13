--1. The field of study with the highest approval rate among all applications
WITH statistik AS (
SELECT
    "SUN5 inriktning namn" AS inriktning,
    COUNT(*) AS antal_ansokningar,
    COUNT(*) FILTER (WHERE "Beslut" = 'Beviljad') AS antal_beviljade
FROM df_tabell3
WHERE "Utbildningsområde" = 'Data/IT'
  AND "SUN5 inriktning namn" IS NOT NULL
GROUP BY "SUN5 inriktning namn"
HAVING COUNT(*) > 5
), --- check this first, and save the result in statistik
andelar AS (
    SELECT
        *,
        100.0 * antal_beviljade / antal_ansokningar AS beviljandegrad
    FROM statistik
) ---do this later, save the result to andelar
SELECT DISTINCT
    FIRST_VALUE(inriktning) OVER rangordning AS inriktning,
    FIRST_VALUE(antal_ansokningar) OVER rangordning AS antal_ansokningar,
    FIRST_VALUE(antal_beviljade) OVER rangordning AS antal_beviljade,
    ROUND(FIRST_VALUE(beviljandegrad) OVER rangordning, 2) AS beviljandegrad_pct
FROM andelar
WINDOW rangordning AS (
    ORDER BY beviljandegrad DESC, antal_ansokningar DESC, inriktning ASC
);



---2. In the data/IT sector, what is the approval rate for projects or specializations 
--related to AI—specifically those that explicitly include terms like "AI," "ML," "Machine Learning" 
--or "deep Learning" in their educational program titles or SUN5 specialization categories?

WITH it AS (
    SELECT
        "Diarienummer",
        "Utbildningsnamn",
        "SUN5 inriktning namn",
        "Beslut"
    FROM df_tabell3
    WHERE "Utbildningsområde" = 'Data/IT'
      AND "Diarienummer" IS NOT NULL
),
matchade AS (
    SELECT "Diarienummer"
    FROM it
    WHERE regexp_matches("Utbildningsnamn", '\b(AI|ML|Machine Learning|Deep Learning|maskininlärning)\b', 'i')

    UNION

    SELECT "Diarienummer"
    FROM it
    WHERE regexp_matches("SUN5 inriktning namn", '\b(AI|ML|Machine Learning|Deep Learning|maskininlärning)\b', 'i')
)
SELECT
    COUNT(DISTINCT m."Diarienummer") AS antal_ansokningar,
    COUNT(DISTINCT m."Diarienummer")
        FILTER (WHERE it."Beslut" = 'Beviljad') AS antal_beviljade,
    ROUND(
        100.0 * COUNT(DISTINCT m."Diarienummer")
            FILTER (WHERE it."Beslut" = 'Beviljad')
        / NULLIF(COUNT(DISTINCT m."Diarienummer"), 0),
        2
    ) AS beviljandegrad_pct
FROM matchade AS m
JOIN it USING ("Diarienummer");---use  Diarienummer from matchade，get information from 'it'



--3. How many applications within Data/IT have Python, Java, or .NET in the name of the educational program, 
--and how many of them have been approved?

WITH tekniker(teknik, monster) AS (
    VALUES
        ('Utvecklare', 'utvecklare\b'),
        ('Analytiker', 'analytiker\b'),
        ('Ingenjör',   'ingenjör\b')
)
SELECT
    t.teknik,
    COUNT(d."Utbildningsnamn") AS antal_ansokningar,
    COUNT(*) FILTER (WHERE d."Beslut" = 'Beviljad') AS antal_beviljade
FROM tekniker AS t
LEFT JOIN df_tabell3 AS d
    ON d."Utbildningsområde" = 'Data/IT'
    AND regexp_matches(d."Utbildningsnamn", t.monster, 'i')
GROUP BY t.teknik
ORDER BY antal_ansokningar DESC, t.teknik;