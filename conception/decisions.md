# Categorie
La cliente nous donne une liste exhaustive de catégorie, on pourrait faire une ENUM pour limiter le choix de catégorie
> La décision prise : faire une table de catégorie, pour pouvoir en ajouter ou en supprimer, suivant les évolutions futures de la Remise

# Réparation 
La cliente souhaite pouvoir retrouver la quantité d'heures passée par les bénévoles pour une réparation (même si ça échoue). 
> La décision prise : Prendre en compte sur chaque réparation l'heure de début et fin de la réparation
> Ce qu'il faudrait ajouter : un suivi plus précis des horaires à chaque jours passés en réparation par le bénévole, quand l'objet n'est plus en réparation car finalement jugé irréparable, quand même prendre en compte le temps passé pour valoriser l'action des bénévoles dans les bilans de fin d'année.

# Coordonnées 
> Le choix a été fait de ne prendre que numéro de téléphone et mail, pas d'adresse postale.
> On pourrait imaginer le prendre en compte, notamment pour les statistiques de provenances des clients et adhérents pour les bilans. A revoir lors d'un point d'étape avec la cliente.

# Personnes
Plusieurs types de personnes existe : les clients, les adhérents, les bénévoles, les donateurs... Certains n'appartiennent quà une unique catégorie, d'autres à plusieurs, voir à toutes.
> La décision prise : un table Personne qui regroupe tout ce petit monde. La mise en place d'un statut_adhesion pour noter si oui ou non ils le sont. Les bénévoles ayant des missions supplémentaires (réparation, animation des ateliers), ils sont identifiés de manières plus spécifiques qu'un simple booléen.

# Disponibilité des bénévoles
Il est précisé que la cliente doit savoir qui est disponible pour animer tel ou tel atelier, mais pas de gestion de planning prévu.
> La décision prise : les bénévoles peuvent dire s'ils le sont ou non  (entrée disponible en booléen dans la table Bénévole), par exemple s'ils sont en vacances ou autres.
> Ce qu'on pourrait ajouter : une gestion plus fine des temps de présence, par exemple par plage de date, en spécifiant les jours une période (ex : de mars à juin, uniquement les mardis et jeudis).