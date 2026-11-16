# --- ZADANIE 1 ---
select * from pracownik;
SELECT CONSTRAINT_NAME, TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
WHERE CONSTRAINT_TYPE = 'FOREIGN KEY' 
AND TABLE_NAME = 'zadanie';

SELECT CONSTRAINT_NAME, TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
WHERE CONSTRAINT_TYPE = 'FOREIGN KEY' 
AND TABLE_NAME = 'projekt';

alter table projekt drop foreign key menadzer_projektu;
alter table zadanie drop foreign key zadanie_ibfk_1;

alter table pracownik modify id_pracownika int not null;

alter table pracownik drop primary key;

alter table pracownik add primary key (id_pracownika);

select * from zadanie;

alter table zadanie add constraint zadanie_ibfk_1
foreign key (pracownik)
references pracownik(id_pracownika)
on delete set null;

alter table projekt add constraint menadzer_projektu
foreign key (menadzer_projektu)
references pracownik(id_pracownika);

# --- ZADANIE 2 ---
alter table zadanie add column godziny_szacowane int default 8;

select * from zadanie;

update zadanie set godziny_szacowane = 6 where id_zadania = 1;
update zadanie set godziny_szacowane = 8 where id_zadania = 2;
update zadanie set godziny_szacowane = 12 where id_zadania = 3;

alter table zadanie alter column godziny_szacowane set default 6;

insert into zadanie(id_zadania,nazwa_zadania,priorytet,opis,pracownik,projekt,sprint) values(4,"Sprzatanie kibla", "wysoki","Brudny kibel",2,2,1);

delete from zadanie where id_zadania = 4;

# --- ZADANIE 3 ---
select * from projekt;

alter table projekt add column opis_kartki varchar(50) null;

alter table projekt modify opis_kartki varchar(200);

update projekt set opis_kartki = "MVP" where id_projektu = 1;
update projekt set opis_kartki = "pilne wdrożenie" where id_projektu = 2;
update projekt set opis_kartki = "MVP" where id_projektu = 3;
alter table projekt drop column opis_kartki;

# --- ZADANIE 4 ---
select * from zadanie;

alter table zadanie drop foreign key projekt;

alter table zadanie add constraint projekt
foreign key (projekt)
references projekt(id_projektu)
on delete set null;

select * from projekt;
delete from projekt where id_projektu = 3;

select * from zadanie;
