-- Insérer au moins 4 clients.
INSERT INTO clients (nom_client,prenom_client)
  VALUES ('yassir','benjabbor'),
		 ('sohayb','bennani'),
         ('moncef','baraka'),
         ('ahmed','ahmedi'),
         ('kamal','rahimi');
         
-- SELECT * FROM clients;
-- Insérer au moins 3 cartes de fidélité.

INSERT INTO cartes_fidelite(num_carte,date_creation,id_client)
VALUES (200194,'2026-06-01',2),
	   (567382,'2026-07-20',3),
       (892028,'2026-01-13',1),
       (893013,'2026-09-19',4);

-- Insérer au moins 6 commandes.

INSERT INTO commandes(date_cmd,montant_totale,id_client)
VALUES ('2026-10-12',100,1),
	   ('2026-12-29',90,4),
       ('2026-07-20',30,2),
       ('2027-01-13',500,1),
       ('2026-11-19',70,2),
       ('2026-11-09',90,5);
