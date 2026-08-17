# DICTIONNAIRE DE DONNEES


| NOM | DESCRIPTION | TYPE |TAILLE | CONTRAINTES | REMARQUES | 
| --- | --- | --- | --- | --- | --- |  
| nom_donneur | Nom de la personne faisant un don | VARCHAR | 50 | Obligatoire | ... |  
| tel_donneur | Numéro de téléphone du donneur | VARCHAR | 15 | Obligatoire | ... |  
| statut_adhesion | Si le donneur est adhérent ou pas | BOOLEEN | --- | Obligatoire | Par défaut false |  
| numero_objet | Numéro de l'objet | INT | --- | Identifiant, automatique ? | ... |  
| nom_objet | Nom de l'objet | VARCHAR | 50 | Obligatoire | ... |  
| categorie_objet | Catégorie à laquelle l'objet appartient | ENUM CATEGORIE | --- | Obligatoire | Choix entre : mobilier, électroménager, livres, vaisselle, textile, jouets, bricolage |  
| etat_arrivee | Etat de l'objet à son arrivée | ENUM ETAT | --- | Obligatoire | Choix entre : bon état, à réparer, hors services |  
| poids_objet | Poids de l'objet | SMALLINT | --- | Obligatoire | ... |  
| statut_objet | Statut de l'objet dans son parcours | ENUM STATUT | --- | Obligatoire, au delà de 6 mois statut forcé : sorti | Choix entre : arrivé, trié, en réparation, mis en rayon, vendu, sorti -- par défaut arrivé |  
| debut_reparation | Date de début de réparation d'un objet | DATE | --- | Obligatoire | ... |  
| fin_reparation | Date de fin de réparation d'un objet | DATE | --- | Obligatoire | ... |  
| prix_objet | Prix fixé pour la vente de l'objet | INT | --- | Obligatoire | ... |  
| date_vente | Date de vente de l'objet | DATE | --- | Obligatoire | ... |  
| prix_vente | Prix réellement payé de l'objet | INT | --- | Obligatoire | ... |  
| mode_paiement | Mode de paiement du client | ENUM MODE | --- | Obligatoire | Choix entre : espèces, CB, chèques, virements, autre |  
| nom_benevole | Nom du bénévole | VARCHAR | 50 | Obligatoire | ... |  
| prenom_benevole | Prénom du bénévole | VARCHAR | 50 | Obligatoire | ... |  
| tel_benevole | Numéro du bénévole | VARCHAR | 10 | Obligatoire | ... |  
| mail_benevole | Mail du bénévole | VARCHAR | 50 | Obligatoire | ... |  
| competences | Initulé de la compétence | VARCHAR | 20 | Obligatoire | ... |  
| nom_atelier | Nom de l'atelier | VARCHAR | 50 | Obligatoire | ... |  
| date_atelier | Date à laquelle se déroule l'atelier | DATE | ... | Obligaoire | ... |  
| duree_atelier | Durée de l'atelier | SMALLINT | ... | Obligatoire | ... |  
| nbplace | Nombre de places pour l'atelier | SMALLINT | ... | Obligatoire | ... |  
| present | Indique si les gens inscrits sont venus ou non à l'atelier | BOOLEEN | ... | Obligatoire | Par défaut FALSE |  
| ... | ... | ... | ... | ... | ... |  
| ... | ... | ... | ... | ... | ... |  
| ... | ... | ... | ... | ... | ... |  
| ... | ... | ... | ... | ... | ... |  
| ... | ... | ... | ... | ... | ... |  
| ... | ... | ... | ... | ... | ... |  
----
## Questionnements :  
- Que fait-on des objets sortis après 6 mois sans être vendus ? Recyclage ??
- 