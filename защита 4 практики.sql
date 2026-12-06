use contact_lens_production;

SELECT r.title as nazvanie, r.description1 as opisanie, q.description1 as resultat
FROM raw_materials AS r
JOIN raw_material_quality_control AS q
    ON r.raw_material_quality_control_id = q.id
WHERE q.description1 = 'Проверку не прошел';

SELECT AVG(act) AS avg_result
FROM (
    SELECT COUNT(*) AS act
    FROM return_act AS r
    JOIN documentation AS d
        ON r.documentation_id = d.id
    WHERE d.registration_date >= '2026-01-01'AND d.registration_date < '2027-01-01'
    GROUP BY YEAR(d.registration_date)
) AS yearly_returns;