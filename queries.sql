-- afficher les adherents qui ont un status susendu 
SELECT * FROM adherents WHERE status = 'suspendu';

-- afficher les adherents qe leur nom debut par o 
select * from adherents where nom_adherent like 'o%';

-- afficher les email des adherents qui fini par com  
select email from adherents where email like '%com';

-- afficher les ouvrages que sont anner de publier est debut par 194  
select * from Ouvrages where annee_publier like '194%';

-- afficher les ouvrages qui en 5 exemplaire
select * from Ouvrages where NB_exemplaire = 5;

-- afficher les ouvrage qui en publier entre 1900 et 1950
select * from Ouvrages where annee_publier between 1900 and 1950;

-- afficher les ouvrages qui en publier entre 1800 et 1850 
select * from Ouvrages where annee_publier > 1800 and annee_publier < 1850;

-- afficher les prets que son date de sortie est 2027
select * from prets where YEAR(date_sortie) = 2027;

-- afficher la categorie qui ca libelle est informatique
select * from Categories where libelle = 'Informatique';

-- afficher la categorie qui comporte dans ca description le mot 'et'
select * from Categories where description like '% et%';

-- afficher et lister les ouvrage  qui son lauteure JK rowling
SELECT * FROM Ouvrages where auteur ='JK Rowling' order by annee_publier desc;

-- afficher et lister les categories qui son dans sa description debut par livres  
select * from Categories where description like 'livres%' order by libelle asc;

-- afficher et lister 4 des prets qui en la date de retoure relle 2026 avec un decalage de 2 
select * from Prets where YEAR(date_retour_reelle) =2026 order by ID_adherent  limit 4 offset 2 ;

select Adherents.nom_adherent , Prets.date_sortie
	FROM Adherents
	INNER JOIN Prets
	ON Adherents.ID_adherent = Prets.ID_adherent
    ;

select Categories.description ,  Ouvrage_categories.ID_ouvrage
	from Categories
    inner join Ouvrage_categories
    on Categories.ID_category = Ouvrage_categories.ID_category ;

select Ouvrages.titre ,Categories.libelle
	from Ouvrages 
    left join Categories
    on Ouvrages.ID_ouvrage = Categories.ID_category;
	

select Ouvrages.ISBN , Prets.date_retour_prevue
	from Ouvrages
    inner join Prets 
    on Ouvrages.ID_ouvrage = Prets.ID_pret ;
    

select Adherents.nom_adherent , Prets.date_retour_reelle
	from Adherents
    left join Prets 
    ON Adherents.ID_adherent = Prets.ID_pret;
    
    
select Adherents.nom_adherent ,count(Prets.date_sortie) as totale_des_date
	from Prets
    left join Adherents
    on Adherents.ID_adherent = Prets.ID_pret
    group by Adherents.nom_adherent
    ;
    
select Adherents.nom_adherent , count(Prets.date_sortie) from  Adherents
	left join Prets
    on Adherents.ID_adherent = Prets.ID_adherent
	group by Adherents.ID_adherent, Adherents.nom_adherent ;
    

select  Categories.libelle ,SUM(Ouvrages.NB_exemplaire) 
	from Ouvrages
    left join Categories 
    on Categories.ID_category = Ouvrages.ID_ouvrage
    group by Ouvrages.NB_exemplaire ,Categories.libelle ;


select avg(NB_exemplaire) from Ouvrages group by titre ;

select  Ouvrages.annee_publier , avg(Ouvrage_categories.ID_ouvrage)
	from Ouvrages
    inner join Ouvrage_categories 
    on Ouvrages.ID_ouvrage = Ouvrage_categories.ID_ouvrage
	group by  Ouvrage_categories.ID_ouvrage
	;


-- modifier kle nombre dexemplaire en 10 de l'ouvrage 'Les Misérables'
update Ouvrages set NB_exemplaire = 10 where id_ouvrage =3;


-- verification de check de la date de retoure reelle d'ouvrage il doit etre error 
update Prets set date_retour_reelle ='2025-03-04' where id_pret =3;

-- verification de check de la date de retoure prevue d'ouvrage il doit etre error 
update Prets set date_retour_prevue ='2022-07-09' where id_pret =3;

-- modifier l'email de sohayb banani en ajouton 2003
update Adherents set email ='sohayb.bennani2003@gmail.com' where ID_adherent =2;

-- verification  et restrict en supprimon un adherent resultat : error 
delete from Adherents where id_adherent =4 ;

-- verification  et cascade en supprimon un adherent resultat : supression de table Ouvrage_categories aussi 
delete from Categories where ID_category =9 ;

-- insertion des donner invalider et non autoriser resultat error de check
insert into Prets(date_sortie,date_retour_prevue,date_retour_reelle,ID_adherent,ID_ouvrage)
	VALUES ('2027-08-12','2025-02-03',null,9,5);

-- insertion des donner qui ne son pas existe dans un autre tableau resultat error 
insert into Prets(date_sortie,date_retour_prevue,date_retour_reelle,ID_adherent,ID_ouvrage)
	VALUES ('2027-08-12','2027-09-03',null,11,5);


-- verification de ISBN d'un ouvrage  resultat : error car isbn est unique 
update Ouvrages set ISBN = '9782253096344' where id_ouvrage = 2;



select * from adherents ;
select * from prets ;
select * from Ouvrages;
select * from Categories;
select * from Ouvrage_categories ;