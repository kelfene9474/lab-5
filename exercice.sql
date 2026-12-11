USE bibliotheque;

SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours
FROM EMPRUNT e
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;
WITH disponibilite AS (
  SELECT 
    COUNT(*) AS total_ouvrages,
    SUM(CASE WHEN disponible THEN 1 ELSE 0 END) AS nb_disponibles
  FROM OUVRAGE
)
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours,
  d.total_ouvrages,
  d.nb_disponibles,
  ROUND(d.nb_disponibles * 100.0 / d.total_ouvrages, 2) AS taux_disponibilite
FROM EMPRUNT e
CROSS JOIN disponibilite d
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt),
  d.total_ouvrages,
  d.nb_disponibles
ORDER BY annee, mois;
