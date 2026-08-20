-- Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?
SELECT
    COUNT(o.numero_objet) AS nb_objets,
    SUM(o.poids_objet) AS poids_total
FROM objet o
JOIN depot d ON d.id_depot = o.id_depot
WHERE EXTRACT(YEAR FROM d.date_don) = EXTRACT(YEAR FROM CURRENT_DATE - INTERVAL '1 month')
  AND EXTRACT(MONTH FROM d.date_don) = EXTRACT(MONTH FROM CURRENT_DATE - INTERVAL '1 month');


-- Quels objets sont actuellement en rayon, et depuis combien de temps ?
SELECT
    numero_objet,
    nom_objet,
    date_mise_en_rayon,
    CURRENT_DATE - date_mise_en_rayon AS jours_en_rayon
FROM objet
WHERE statut_objet = 'en rayon'
ORDER BY date_mise_en_rayon;


-- Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?
SELECT
    c.nom_categorie,
    COUNT(o.numero_objet) AS nb_ventes,
    SUM(o.prix_vente) AS chiffre_affaires
FROM objet o
JOIN categories c ON c.id_categorie = o.id_categorie
WHERE o.statut_objet = 'vendu'
GROUP BY c.nom_categorie
ORDER BY nb_ventes DESC;


-- Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?
SELECT
    SUM(EXTRACT(EPOCH FROM (fin_reparation - debut_reparation)) / 3600) AS heures_totales
FROM reparer
WHERE fin_reparation IS NOT NULL
  AND EXTRACT(YEAR FROM debut_reparation) = EXTRACT(YEAR FROM CURRENT_DATE);


-- Quel est le taux de réussite des réparations, par bénévole et globalement ?

-- Par bénévole
SELECT
    p.id_personne,
    p.nom_personne,
    p.prenom_personne,
    SUM(CASE WHEN r.fin_reparation IS NOT NULL THEN 1 ELSE 0 END) AS reparations_terminees,
    SUM(CASE WHEN r.fin_reparation IS NOT NULL AND r.resultat_reparation THEN 1 ELSE 0 END) AS reparations_reussies,
    ROUND(
        100.0 * SUM(CASE WHEN r.fin_reparation IS NOT NULL AND r.resultat_reparation THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN r.fin_reparation IS NOT NULL THEN 1 ELSE 0 END), 0),
        1
    ) AS taux_reussite_pct
FROM reparer r
JOIN benevole b ON b.id_benevole = r.id_benevole
JOIN personne p ON p.id_personne = b.id_personne
GROUP BY p.id_personne, p.nom_personne, p.prenom_personne
ORDER BY taux_reussite_pct DESC NULLS LAST;

-- Globalement
SELECT
    SUM(CASE WHEN fin_reparation IS NOT NULL THEN 1 ELSE 0 END) AS reparations_terminees,
    SUM(CASE WHEN fin_reparation IS NOT NULL AND resultat_reparation THEN 1 ELSE 0 END) AS reparations_reussies,
    ROUND(
        100.0 * SUM(CASE WHEN fin_reparation IS NOT NULL AND resultat_reparation THEN 1 ELSE 0 END)
        / SUM(CASE WHEN fin_reparation IS NOT NULL THEN 1 ELSE 0 END),
        1
    ) AS taux_reussite_global_pct
FROM reparer;


-- Quelles personnes nous ont fait plus de trois dépôts ?
SELECT
    p.id_personne,
    p.nom_personne,
    p.prenom_personne,
    COUNT(d.id_depot) AS nb_depots
FROM personne p
JOIN depot d ON d.id_personne = p.id_personne
GROUP BY p.id_personne, p.nom_personne, p.prenom_personne
HAVING COUNT(d.id_depot) > 3
ORDER BY nb_depots DESC;


-- Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?
SELECT SUM(poids_objet) AS poids_detourne
FROM objet
WHERE statut_objet != 'recyclé';


-- Quel est le taux de présence réelle sur nos ateliers ?
-- Par atelier
SELECT
    a.nom_atelier,
    SUM(CASE WHEN part.present IS NOT NULL THEN 1 ELSE 0 END) AS inscrits_pointes,
    SUM(CASE WHEN part.present THEN 1 ELSE 0 END) AS presents,
    ROUND(
        100.0 * SUM(CASE WHEN part.present THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN part.present IS NOT NULL THEN 1 ELSE 0 END), 0),
        1
    ) AS taux_presence_pct
FROM atelier a
JOIN participer part ON part.id_atelier = a.id_atelier
GROUP BY a.id_atelier, a.nom_atelier
ORDER BY taux_presence_pct DESC NULLS LAST;

-- Globalement
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN present THEN 1 ELSE 0 END)
        / SUM(CASE WHEN present IS NOT NULL THEN 1 ELSE 0 END),
        1
    ) AS taux_presence_global_pct
FROM participer;


-- Quels bénévoles ont la compétence « électricité » et sont disponibles pour animer un atelier ?
SELECT
    p.id_personne,
    p.nom_personne,
    p.prenom_personne
FROM benevole b
JOIN personne p ON p.id_personne = b.id_personne
JOIN maitriser m ON m.id_benevole = b.id_benevole
JOIN competence c ON c.id_competence = m.id_competence
WHERE c.nom_competence = 'Électricité'
  AND b.disponibilite = true;


-- Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?
SELECT
    numero_objet,
    nom_objet,
    date_mise_en_rayon
FROM objet
WHERE statut_objet = 'en rayon'
  AND date_mise_en_rayon < CURRENT_DATE - INTERVAL '6 months'
ORDER BY date_mise_en_rayon;