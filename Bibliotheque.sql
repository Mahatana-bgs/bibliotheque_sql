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

--4. Pour chaque exemplaire en mauvais état : son code-barres, le titre du livre et sa catégorie
SELECT e.code_barre, l.titre, c.libelle AS categorie
FROM exemplaire e
JOIN livre l ON l.id_livre = e.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE e.etat = 'mauvais'
ORDER BY c.libelle, l.titre
;

--5. Les livres d'Albert Camus avec leur catégorie
SELECT l.titre, c.libelle AS categorie
FROM livre l
JOIN categorie c ON c.id_categorie = l.id_categorie
JOIN ecrire ec ON ec.id_livre = l.id_livre
JOIN auteur a ON a.id_auteur = ec.id_auteur
WHERE a.prenom = 'Albert'
AND a.nom = 'Camus'
ORDER BY l.titre
;

--6. L'historique des emprunts de Lova Rasoanaivo (date d'emprunt, titre, date de retour), du plus récent au plus ancien
SELECT em.date_emprunt, l.titre, em.date_retour
FROM emprunt em
JOIN adherent ad ON ad.id_adherent = em.id_adherent
JOIN exemplaire ex ON ex.id_exemplaire = em.id_exemplaire
JOIN livre l ON l.id_livre = ex.id_livre
WHERE ad.prenom = 'Lova'
AND ad.nom = 'Rasoanaivo'
ORDER BY em.date_emprunt DESC
;

--7. Les filleuls d'Andrianina Rakotomalala
SELECT f.nom, f.prenom
FROM adherent f
JOIN adherent p ON p.id_adherent = f.id_parrain
WHERE p.prenom = 'Andrianina'
AND p.nom = 'Rakotomalala'
ORDER BY f.nom, f.prenom
;

--8. Les livres qui n'ont jamais été empruntés, par aucun de leurs exemplaires
SELECT l.titre
FROM livre l
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre, l.titre
HAVING COUNT(em.id_exemplaire) = 0
ORDER BY l.titre
;

--9. Les auteurs qui ont écrit ou co-écrit au moins deux livres, avec leur nombre de livres
SELECT a.prenom,a.nom,
COUNT(DISTINCT ec.id_livre) AS nb_livres
FROM auteur a
JOIN ecrire ec ON ec.id_auteur = a.id_auteur
GROUP BY a.id_auteur, a.prenom, a.nom
HAVING COUNT(DISTINCT ec.id_livre) >= 2
ORDER BY nb_livres DESC, a.nom, a.prenom
;

--10. Les cinq livres les plus empruntés, tous exemplaires confondus
SELECT l.titre,
COUNT(em.id_exemplaire) AS nb_emprunts
FROM livre l
JOIN exemplaire ex ON ex.id_livre = l.id_livre
JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nb_emprunts DESC, l.titre
LIMIT 5
;

--11. Pour chaque adhérent, le nombre d'emprunts rendus après la date prévue, du plus grand au plus petit
SELECT ad.nom, ad.prenom,
COUNT(*) AS nb_retards
FROM adherent ad
JOIN emprunt em ON em.id_adherent = ad.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY ad.id_adherent, ad.nom, ad.prenom
ORDER BY nb_retards DESC, ad.nom, ad.prenom
;

--12. Le nombre de filleuls de chaque parrain
SELECT p.nom, p.prenom,
COUNT(f.id_adherent) AS nb_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent, p.nom, p.prenom
ORDER BY nb_filleuls DESC, p.nom, p.prenom
;

--13. La durée moyenne des emprunts rendus, par catégorie, arrondie à une décimale
SELECT c.libelle AS categorie,
ROUND(AVG(em.date_retour - em.date_emprunt), 1) AS duree_moyenne_jours
FROM emprunt em
JOIN exemplaire ex ON ex.id_exemplaire = em.id_exemplaire
JOIN livre l ON l.id_livre = ex.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE em.date_retour IS NOT NULL
GROUP BY c.id_categorie, c.libelle
ORDER BY c.libelle
;

--14. Les adhérents qui ont actuellement plus d'un emprunt en cours
SELECT ad.nom, ad.prenom,
COUNT(*) AS nb_emprunts_en_cours
FROM adherent ad
JOIN emprunt em ON em.id_adherent = ad.id_adherent
WHERE em.date_retour IS NULL
GROUP BY ad.id_adherent, ad.nom, ad.prenom
HAVING COUNT(*) > 1
ORDER BY nb_emprunts_en_cours DESC, ad.nom, ad.prenom
;

--15. Pour chaque catégorie : le nombre de livres, le nombre d'exemplaires et le nombre total d'emprunts
SELECT c.libelle AS categorie,
COUNT(DISTINCT l.id_livre) AS nb_livres,
COUNT(DISTINCT ex.id_exemplaire) AS nb_exemplaires,
COUNT(em.id_emprunt) AS nb_emprunts
FROM categorie c
LEFT JOIN livre l ON l.id_categorie = c.id_categorie
LEFT JOIN exemplaire ex ON ex.id_livre = l.id_livre
LEFT JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY c.id_categorie, c.libelle
ORDER BY c.libelle
;