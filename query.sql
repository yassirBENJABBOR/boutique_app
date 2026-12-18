-- 1. Lister tous les clients.
select * from clients;
select * from cartes_fidelite;
select * from commandes;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
select * from commandes where montant_totale = 100 order by montant_totale desc ;

-- 3. Lister les clients qui ont une carte de fidélité.
select clients.id_client,cartes_fidelite.id_carte from clients 
inner join cartes_fidelite
on clients.id_client = cartes_fidelite.id_client ;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.


select clients.id_client , count(commandes.id_commande) from clients 
left join commandes 
on clients.id_client = commandes.id_client 
group by clients.id_client;


-- 5. Calculer le montant total des commandes.
select sum(montant_totale) as montant_totale_des_commande from commandes ;


-- 6. Trouver le montant de la commande la plus chère.

select max(montant_totale) as montant_le_plus_chere from commandes ;



-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.

select clients.id_client , count(commandes.id_commande) as nombre_de_commande from clients 
inner join commandes
on clients.id_client =commandes.id_client
group by commandes.id_client
having nombre_de_commande >=2
order by nombre_de_commande desc
;



-- 8a. Insérer une commande de 120 MAD pour un client existant.

insert into commandes(date_cmd,montant_totale,id_client)
values ('2027-02-03',120,5);


-- 8b. Modifier le montant de cette commande à 150 MAD.

update commandes set  montant_totale =150 where id_commande =7 ; 

-- 8c. Supprimer cette même commande.

delete from commandes where id_commande=7 ; 



