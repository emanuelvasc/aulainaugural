/*Aula inaugural - Banco de dados */
USE aulainaugural;

create database aulainaugural;
use aulainaugural;

/*Tabela de UF*/
create table tabufcidade(
codufcidade int not null auto_increment,
nomeufcidade varchar(40),

constraint pkcodufcidade primary key (codufcidade) 
);

 drop table tabufcidade;
 
/*Tabela de Cargo */
create table tabcargo(
codcargo int not null auto_increment,
nomecargo varchar(40),

constraint pkcodcargo primary key (codcargo));

/*Inserção de Estados*/
insert into tabufcidade (nomeufcidade) values ('MG');
insert into tabufcidade (nomeufcidade) values ('SP');
insert into tabufcidade (nomeufcidade) values ('MT');
insert into tabufcidade (nomeufcidade) values ('BA');
insert into tabufcidade (nomeufcidade) values ('SE');

select * from  tabufcidade;
delete from tabufcidade where codufcidade = 3;

TRUNCATE TABLE tabufcidade;

INSERT INTO tabufcidade (codufcidade, nomeufcidade) VALUES (1, 'MG');
INSERT INTO tabufcidade (codufcidade, nomeufcidade) VALUES (2, 'SP');
INSERT INTO tabufcidade (codufcidade, nomeufcidade) VALUES (4, 'BA');
INSERT INTO tabufcidade (codufcidade, nomeufcidade) VALUES (5, 'SE');

SELECT * FROM tabufcidade;

USE aulainaugural;

INSERT INTO tabufcidade (codufcidade, nomeufcidade) 
VALUES (6, 'MT');

SELECT * FROM tabufcidade;


/*inserção de Cargos*/
insert into tabcargo (nomecargo) values ('Analista de Sistemas');
insert into tabcargo (nomecargo) values ('Medico');
insert into tabcargo (nomecargo) values ('Tecnico em Enfermagem');
insert into tabcargo (nomecargo) values ('Auxiliar de Serviços');
insert into tabcargo (nomecargo) values ('Auxiliar de Escritorio');

/* Tabela de Cidade */
CREATE TABLE tabcidade (
    codcidade INT NOT NULL AUTO_INCREMENT,
    nomecidade VARCHAR(40),
    CONSTRAINT pkcodcidade PRIMARY KEY (codcidade)
);

DESCRIBE tabcidade;

ALTER TABLE tabcidade ADD codufcidade INT;

ALTER TABLE tabcidade 
ADD CONSTRAINT fkcodufcidade 
FOREIGN KEY (codufcidade) REFERENCES tabufcidade(codufcidade);

/* Inserção de Cidades */
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Muriae',1);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Leopoldina',1);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Viçosa',1);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Guarulhos',2);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Taubate',2);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Ubatuba',2);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Xique-Xique',4);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Feira de Santana',4);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Teixeira de Freitas',4);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Aracaju',5);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Lagarto',5);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Itabaiana',5);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Estancia',5);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Cuiaba',6);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Varzea',6);
INSERT INTO tabcidade (nomecidade, codufcidade) VALUES ('Rondonopolis',6);


SELECT * FROM tabcidade;

/*Tabela de Cliente*/
create table tabcliente (
    codcliente int not null auto_increment,
    nomecliente varchar(40),
    datanascliente date,
    emailcliente varchar(40),
    codcidade int,

    constraint pkcodcliente primary key (codcliente),
    constraint fkcodcidade foreign key (codcidade) references tabcidade(codcidade)
);

/*Inserção de Cidades*/

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ana Souza','1998-03-12','ana.souza1@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Bruno Lima','1995-07-25','bruno.lima2@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Carla Mendes','2000-01-18','carla.mendes3@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Diego Rocha','1992-11-09','diego.rocha4@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Eduarda Pires','1999-05-30','eduarda.pires5@email.com',5);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Felipe Araujo','1996-08-14','felipe.araujo6@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Gabriela Nunes','2001-02-03','gabriela.nunes7@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Henrique Batista','1993-09-22','henrique.batista8@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Isabela Farias','1997-06-11','isabela.farias9@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Joao Ribeiro','1994-12-27','joao.ribeiro10@email.com',10);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Karen Lopes','1998-04-08','karen.lopes11@email.com',11);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Lucas Teixeira','2002-10-19','lucas.teixeira12@email.com',12);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Mariana Costa','1995-01-05','mariana.costa13@email.com',13);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Nicolas Prado','1999-07-16','nicolas.prado14@email.com',14);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Olivia Barros','2001-09-28','olivia.barros15@email.com',15);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Paulo Macedo','1993-03-21','paulo.macedo16@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Quezia Alves','1997-11-02','quezia.alves17@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Rafael Torres','1996-05-13','rafael.torres18@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Sabrina Guedes','2000-08-24','sabrina.guedes19@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Thiago Moreira','1992-02-07','thiago.moreira20@email.com',5);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ursula Freitas','1999-06-15','ursula.freitas21@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Victor Rezende','1994-12-01','victor.rezende22@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Wesley Moura','1998-09-09','wesley.moura23@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Xuxa Andrade','1990-03-27','xuxa.andrade24@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Yasmin Dantas','2002-07-04','yasmin.dantas25@email.com',10);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Zeca Peixoto','1995-10-18','zeca.peixoto26@email.com',11);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Amanda Cunha','1997-01-29','amanda.cunha27@email.com',12);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Breno Fonseca','1993-04-06','breno.fonseca28@email.com',13);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Camila Rangel','2000-11-14','camila.rangel29@email.com',14);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Daniel Paiva','1996-08-20','daniel.paiva30@email.com',15);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Elaine Morais','1994-02-10','elaine.morais31@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Fabio Neves','1991-06-22','fabio.neves32@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Gisele Tavares','1998-09-03','gisele.tavares33@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Hugo Pacheco','1995-12-19','hugo.pacheco34@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ivana Silveira','2000-05-07','ivana.silveira35@email.com',5);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Jonas Guimaraes','1993-08-28','jonas.guimaraes36@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Kelly Antunes','1997-11-11','kelly.antunes37@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Leandro Couto','1992-04-16','leandro.couto38@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Monica Figueiredo','1999-01-02','monica.figueiredo39@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Nelson Duarte','1994-07-30','nelson.duarte40@email.com',10);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Otavio Rios','2001-03-09','otavio.rios41@email.com',11);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Priscila Siqueira','1996-10-26','priscila.siqueira42@email.com',12);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Renato Lobo','1993-05-18','renato.lobo43@email.com',13);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Silvia Pontes','1998-12-05','silvia.pontes44@email.com',14);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Tales Meireles','1995-02-23','tales.meireles45@email.com',15);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ulisses Cabral','1991-09-14','ulisses.cabral46@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Vanessa Leal','1999-06-01','vanessa.leal47@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('William Sampaio','1994-11-20','william.sampaio48@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Xavier Monteiro','1992-08-08','xavier.monteiro49@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Yuri Camargo','2000-04-17','yuri.camargo50@email.com',5);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Zilda Rocha','1997-01-31','zilda.rocha51@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Alessandro Furtado','1993-03-03','alessandro.furtado52@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Bianca Lemos','1998-07-12','bianca.lemos53@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Caio Pinheiro','1995-10-04','caio.pinheiro54@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Debora Amaral','2001-02-25','debora.amaral55@email.com',10);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Elias Queiroz','1994-06-18','elias.queiroz56@email.com',11);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Fernanda Gallo','1999-09-29','fernanda.gallo57@email.com',12);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Gustavo Abreu','1996-12-10','gustavo.abreu58@email.com',13);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Helena Motta','1998-05-22','helena.motta59@email.com',14);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Igor Brandao','1992-08-15','igor.brandao60@email.com',15);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Julia Nogueira','2000-11-06','julia.nogueira61@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Kevin Rocha','1995-01-19','kevin.rocha62@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Larissa Viana','1997-04-30','larissa.viana63@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Marcelo Azevedo','1993-07-07','marcelo.azevedo64@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Natalia Borges','1999-10-23','natalia.borges65@email.com',5);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Orlando Pimentel','1994-02-14','orlando.pimentel66@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Patricia Maciel','1996-06-27','patricia.maciel67@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ricardo Salgado','1991-09-05','ricardo.salgado68@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Simone Valente','1998-12-28','simone.valente69@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Tiago Falcao','2001-03-16','tiago.falcao70@email.com',10);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ubirajara Lopes','1993-05-09','ubirajara.lopes71@email.com',11);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Valeria Pinho','1997-08-21','valeria.pinho72@email.com',12);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Wallace Cunha','1995-11-13','wallace.cunha73@email.com',13);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Ximena Duarte','1999-01-24','ximena.duarte74@email.com',14);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Yago Teodoro','2000-06-02','yago.teodoro75@email.com',15);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Zoe Martins','1998-09-17','zoe.martins76@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Arthur Belmonte','1994-12-09','arthur.belmonte77@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Beatriz Fialho','2001-04-26','beatriz.fialho78@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Cesar Maluf','1992-07-18','cesar.maluf79@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Denise Pacheco','1996-10-30','denise.pacheco80@email.com',5);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Enzo Rangel','2000-02-11','enzo.rangel81@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Flavia Cunegundes','1995-05-24','flavia.cunegundes82@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Gilberto Afonso','1993-08-06','gilberto.afonso83@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Heloisa Barcellos','1999-11-27','heloisa.barcellos84@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Icaro Peixoto','1997-03-15','icaro.peixoto85@email.com',10);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Janaina Prado','1994-06-08','janaina.prado86@email.com',11);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Kleber Assis','1991-09-19','kleber.assis87@email.com',12);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Luana Peres','1998-12-02','luana.peres88@email.com',13);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Matheus Guedes','2000-04-14','matheus.guedes89@email.com',14);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Noemi Campos','1996-07-29','noemi.campos90@email.com',15);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Osvaldo Torres','1993-10-10','osvaldo.torres91@email.com',1);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Paloma Brito','1999-01-22','paloma.brito92@email.com',2);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Rogério Lins','1995-05-05','rogerio.lins93@email.com',3);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Samara Coutinho','2001-08-18','samara.coutinho94@email.com',4);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Tadeu Muniz','1994-11-01','tadeu.muniz95@email.com',5);

insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Uelinton Braga','1997-02-13','uelinton.braga96@email.com',6);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Vitoria Rezende','2000-06-25','vitoria.rezende97@email.com',7);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Wagner Pupo','1992-09-07','wagner.pupo98@email.com',8);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Xande Guarini','1996-12-21','xande.guarini99@email.com',9);
insert into tabcliente (nomecliente,datanascliente,emailcliente,codcidade) values ('Yohana Pires','1999-04-03','yohana.pires100@email.com',10);

SELECT * FROM tabcliente;

/*Tabela de Funcionário*/

create table tabfuncionario (
    codfuncionario int not null auto_increment,
    nomefuncionario varchar(40),
    salariofuncionario decimal(10,2),
    codcidade int,

    constraint pkcodfuncionario primary key (codfuncionario),
    constraint fkcodcidadefuncionario foreign key (codcidade) references tabcidade(codcidade)
);

select * from tabcargo;
alter table tabfuncionario add codcargo int;
alter table tabfuncionario add constraint fkcodfuncionario foreign key (codcargo) references tabcargo(codcargo);
insert into tabfuncionario (nomefuncionario,salariofuncionario,codcidade)

ALTER TABLE tabfuncionario 
ADD codcargo INT;

ALTER TABLE tabfuncionario 
ADD CONSTRAINT fkcodcargo_funcionario 
FOREIGN KEY (codcargo) 
REFERENCES tabcargo(codcargo);

DESCRIBE tabfuncionario;

INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Rodrigo Santos',2580.22,1,2);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Ana Paula Lima',2100.00,2,4);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Carlos Eduardo',3200.50,4,6);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Mariana Souza',1850.75,1,8);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Bruno Ferreira',2700.00,5,10);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Juliana Rocha',2950.90,3,12);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Rafael Mendes',2400.00,2,14);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Patricia Nogueira',3100.40,4,1);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Lucas Almeida',1980.00,1,3);
INSERT INTO tabfuncionario (nomefuncionario,salariofuncionario,codcargo,codcidade) VALUES ('Fernanda Costa',2600.30,5,5);

select tabfuncionario.nomefuncionario as 'Nome Funcionário',tabcidade.nomecidade as 'Nome Cidade', nomecargo as 'Nome Cargo'
from tabfuncionario 
inner join tabcidade on 
tabfuncionario.codcidade = tabcidade.codcidade
inner join tabcargo on
tabfuncionario.codcargo = tabcargo.codcargo
where tabcidade.nomecidade = 'Itabaiana' and tabcargo.nomecargo = 'Medico'
and salariofuncionario >3500.00;

select * from tabfuncionario order by nomefuncionario desc;
select * from tabcargo;
select * from tabufcidade;
select * from tabcidade;






