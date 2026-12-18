-- Créer la base de données.
DROP database boutique ;
create database boutique ;
use boutique ;


-- Créer la table des clients.

create table clients (
	id_client INT unique primary key auto_increment ,
    nom_client varchar(50) ,
    prenom_client varchar(50)
);


-- Créer la table des cartes de fidélité.

create table cartes_fidelite (
	id_carte INT primary key unique auto_increment ,
    num_carte INT UNIQUE,
    date_creation date ,
    id_client int ,
    foreign key (id_client) references clients (id_client)
);


-- Créer la table des commandes.

create table commandes (
	id_commande int primary key unique auto_increment ,
    date_cmd date ,
    montant_totale INT ,
    id_client INT ,
    foreign key (id_client) references clients(id_client)
    

);

