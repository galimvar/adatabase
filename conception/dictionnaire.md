# DICTIONNAIRE DE DONNEES


| NOM | DESCRIPTION | TYPE |TAILLE | CONTRAINTES | REMARQUES | 
| --- | --- | --- | --- | --- | --- |    
| id_personne | Identification de l'usager | INT | --- | Généré automatiquement, obligatoire | --- |  
| nom_personne | Nom de l'usager | VARCHAR | 50 | Obligatoire | --- |  
| prenom_personne | Prénom de l'usager | VARCHAR | 50 | Obligatoire | --- | 
| tel_personne | Téléphone de l'usager | VARCHAR | 12 | Obligatoire | --- |  
| mail_personne | Adresse email de l'usager | VARCHAR | 50 | Obligatoire | --- |  
| statut_adhesion | Si l'usager est adhérent ou non | BOOLEAN | --- | Obligatoire | Faux par défaut |  
| --- | --- | --- | --- | --- | --- |  
| id_benevole | Identification du bénévole | INT | --- | Généré automatiquement, obligatoire | --- |  
| date_entree | Date d'entrée en tant que bénévole | DATE | --- | Obligatoire | --- |  
| disponibilite | Si le bénévole est disponible ou non | BOOLEEN | --- | Obligatoire | --- | 
| --- | --- | --- | --- | --- | --- | 
| id_atelier | Identification de l'atelier | INT | --- | Généré automatiquement, obligatoire | --- |  
| nom_atelier | Intitulé de l'atelier | VARCHAR | 50 | Obligatoire | --- |  
| date_atelier | Date où se déroule l'atelier | DATE | --- | Obligatoire | --- |  
| duree_atelier | Durée en heures de l'atelier | FLOAT | --- | Obligatoire | --- |  
| nb_place | Nombre de places pour l'atelier | SMALLINT | --- | Obligatoire | --- |  
| --- | --- | --- | --- | --- | --- | 
| id_vente | Identification de la vente | INT | --- | Généré automatiquement, obligatoire | --- |  
| date_vente | Date à laquelle un objet est vendu | DATE | --- | Obligatoire | --- |  
| mode_paiement | Moyen de paiement utilisé | ENUM modepaiement | --- | Obligatoire | Au choix entre : espèces, CB, chèques | 
| --- | --- | --- | --- | --- | --- | 
| id_depot | Identification du dépôt | INT | --- | Généré automatiquement, obligatoire | --- |  
| date_don | Date à laquelle un objet a été déposé | DATE | --- | Obligatoire | --- |
| lieux_don | Lieux de collecte de l'objet | VARCHAR | 50 | Obligatoire | --- |  
| --- | --- | --- | --- | --- | --- | 
| id_categorie | Identification de la categorie | INT | --- | Généré automatiquement, obligatoire | --- |  
| nom_categorie | Nom de la catégorie | VARCHAR | 50 | Obligatoire | --- |  
| --- | --- | --- | --- | --- | --- | 
| numero_objet | Identification de l'objet | INT | --- | Généré automatiquement, obligatoire | --- |  
| nom_objet | Désignation de l'objet | VARCHAR | 50 | Obligatoire | --- |  
| etat_arrive | Etat de l'objet | ENUM ETAT | --- | Obligatoire | Au choix : bon état, à réparer, hors services |  
| poids_objet | Poids de l'objet en kilos | INT | --- | Obligatoire | --- |  
| statut_objet | Statut de l'objet | ENUM STATUT | --- | Obligatoire | Au choix : arrivé, en réparation, en rayon, vendu, recyclé |  
| prix_objet | Tarif auquel est mis en vente l'objet | INT | --- | --- | non-obligatoire car difficile de donner un prix à un objet non réparé |  
| date_mise_en_rayon | Date de la mise en rayon | DATE | --- | --- | --- | 
| prix_vente | Prix auquel l'objet est réellement vendu | INT | --- | --- | --- |  
| --- | --- | --- | --- | --- | --- | 
| id_competence | Identification de la compétence | INT | --- | Généré automatiquement, obligatoire | --- |  
| nom_competence | Désignation de la compétence | VARCHAR | 50 | Obligatoire | --- |  
| --- | --- | --- | --- | --- | --- | 
| debut_reparation | Date du début des réparation | TIMESTAMP | --- | Obligatoire | --- |  
| fin_reparation | Date de fin des réparation | TIMESTAMP | --- | Obligation | --- |  
| resultat_reparation | Si la réparation à réussi ou non | BOOLEEN | --- | Obligatoire | Par défaut FALSE |  
| date_inscription | Date à laquelle l'usager s'est inscrit à l'atelier | DATE | --- | Obligatoire | --- |  
| present | Si l'usager était présent ou non | BOOLEEN | --- | Obligatoire | --- |  



----
## Questionnements :  
- Que fait-on des objets sortis après 6 mois sans être vendus ? Recyclage ?? --> inutile en sql, on gèrera ça plus tard.
- 