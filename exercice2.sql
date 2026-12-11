USE bibliotheque;

SELECT
    m.nom AS membre,
    e.id AS emprunt,
    e.date_emprunt
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= DATE_SUB((SELECT MAX(date_emprunt) FROM EMPRUNT), INTERVAL 12 MONTH);


SELECT
    m.nom AS membre,
    COUNT(e.id) AS nb_emprunts,
    SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
    ROUND(SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id), 2) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= DATE_SUB((SELECT MAX(date_emprunt) FROM EMPRUNT), INTERVAL 12 MONTH)
GROUP BY m.nom
HAVING COUNT(e.id) > 0;


SELECT
    m.nom AS membre,
    COUNT(e.id) AS nb_emprunts,
    SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
    ROUND(SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id), 2) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= DATE_SUB((SELECT MAX(date_emprunt) FROM EMPRUNT), INTERVAL 12 MONTH)
GROUP BY m.nom
HAVING COUNT(e.id) > 0
ORDER BY nb_emprunts DESC
LIMIT 10;