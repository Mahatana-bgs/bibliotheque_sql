--1. Les livres de la catégorie Informatique (id_categorie = 3) parus après 2000, du plus ancien au plus récent
SELECT l.titre, l.annee_parution
FROM livre l
WHERE l.id_categorie = 3
AND l.annee_parution > 2000
ORDER BY l.annee_parution ASC
;

--2. Les adhérents dont l'adresse e-mail commence par la lettre m, quelle que soit la casse
SELECT *
FROM adherent
WHERE email ILIKE 'm%'
;

--3. Les emprunts effectués en octobre 2026, triés par date
SELECT *
FROM emprunt
WHERE date_emprunt >= '2026-10-01'
AND date_emprunt < '2026-11-01'
ORDER BY date_emprunt ASC
;