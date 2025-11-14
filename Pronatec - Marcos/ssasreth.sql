create database PronatecClube
	default character set utf8
	default collate utf8_general_ci;
use pronatecclube;
create table Profissoes(
	idProfissoes integer unsigned not null auto_increment,
	Descri_Profissao varchar(20) not null,
    primary key(idProfissoes)
)   default charset = utf8;

create table GrauParente(
	idGrauParente integer unsigned not null auto_increment,
	Descri_Grau varchar(20) not null,
    primary key(idGrauParente)
)   default charset = utf8;

create table Socio(
	idSocio integer unsigned not null auto_increment,
	Profissoes_idProfissoes integer unsigned not null,
	Nome_Socio varchar(45) not null,
	Rua_Socio varchar(45) null,
	Numero_Socio varchar(10) null,
	Complem_Socio varchar(20) null,
	Bairro_Socio varchar(20) null,
	Cidade_Socio varchar(45) null,
	Estado_Socio char null,
	Cep_Socio varchar(9) null,
	DataNasc_Socio date not null,
	Sexo_Socio enum('M','F'),
	EstCivil_Socio varchar(15) not null,
	CPF_Socio varchar(14) not null,
	Email_Socio varchar(45) null,
	Celular_Socio varchar(15) not null,
	primary key(idSocio),
	index Socio_FKIndex1(Profissoes_idProfissoes)
)default charset = utf8;

create table Titulo(
	idTitulo integer unsigned not null auto_increment,
    Socio_idSocio integer unsigned not null,
    DataDia_Titulo date not null,
    DataInicio_Ttulo date not null,
    QtdePresta_Titulo float not null,
    Categoria_Titulo enum('R','J','P','T')not null,
    Status_Titulo enum('A','I','S')not null,
    primary key(idTitulo),
    index Titulo_FKIndex(Socio_idSocio)
)default charset = utf8;

create table Dependentes(
	idDependentes integer unsigned not null auto_increment,
    Titulo_idTitulo integer unsigned not null,
    GrauParente_idGrauParente integer unsigned not null,
    Nome_Dependentes varchar(45) not null,
    DataNasc_Dependentes date not null,
    Cpf_Dependentes varchar(15) not null,
    Rua_Dependentes varchar(45) null,
    Bairro_Dependentes varchar(20) null,
    Cidade_Dependentes varchar(20) null,
    Estado_Dependentes char null,
    Cep_Dependentes varchar(9) null,
    Email_Dependentes varchar(45) null,
    Celular_Dependentes varchar(15) not null,
    Status_Dependentes enum('A','I','S') not null,
    primary key(idDependentes),
    index Dependentes_FKIndex1(GrauParente_idGrauParente),
    index Dependetes_FKIndex2(Titulo_idTitulo)
)default charset = utf8;

create table Boleto(
	idBoleto integer unsigned not null auto_increment,
    Titulo_idTitulo integer unsigned not null,
    valor_boleto float not null,
    datavmto_boleto date not null,
    dataemissao_boleto date not null,
    tipopagamento_boleto char not null,
    nossonumero_boleto integer unsigned not null,
    vlrmulta float not null,
    vlrjuros float not null,
    datepagto date null,
    vlrpagto float null,
	vlrpagtojuro float null,
    vlrpagtomulta float null,
    primary key(idBoleto),
    index Boleto_FKindex1(Titulo_idTitulo)
)default charset = utf8;

insert into Profissoes values
	(default, 'Engenheiro Civil'),
    (default, 'Eletricista'),
    (default, 'Empresario'),
    (default, 'Medico'),
    (default, 'Enfermeiro'),
    (default, 'Advogado'),
    (default, 'Pedreiro'),
    (default, 'Carpinteiro'),
    (default, 'Professor'),
    (default, 'Cozinheiro'),
    (default, 'Motorista'),
    (default, 'Dentista');

Select * from profissoes;

insert into GrauParente values
	(default, 'Conjuge'),
    (default, 'Filho/Filha'),
    (default, 'Neto/Neta'),
    (default, 'Irmão/Irmã'),
    (default, 'Pai/Mãe'),
    (default, 'Sobrinho/Sobrinha');
    
Select * from GrauParente;
	
    insert into Socio values
	(default, '');

desc Socio;

alter table Socio modify column Estado_Socio varchar(2);

insert into Socio values
(default,'1','Joao dos Anzois','Rua das alegrias','1234','Fundos','São cristovão','Chapecó','SC','8902-123','1998-10-25','M','Solteiro','123,456,789-12','umemail@dominio.com.br','(49)98765-4321');
insert into Socio values
(default,'2','Marcos','Rua do Lago','4321','Fundo','São Benedito','Xaxim','SC','0010-019','2000-09-12','M','Casado','414,761,009-09','dosmail@dominio.com.br','(54)92311-7910');
insert into Socio values
(default,'3','Marilene','Rua das Luas','5512','Fundos','Zanchinz','Joaçaba','SC','1982-109','1999-01-01','F','Divorciada','111,109,999-00','hnzinz@dominio.com.br','(55)00110-8888');
insert into Socio values
(default,'4','Joana','Rua Vansas','0090','Fundos','Jankelin','Zania','SC','9910-777','2001-12-01','F','Viuva','010,331,562-22','candidize@dominio.com.br','(47)91988-1919');
insert into Socio values
(default,'5','Josoé Consta','Rua Mancinion','0101','Fundos','Vancasin','São Paulo','SP','1810-198','1998-04-15','M','Solteiro','912,1202,651-99','pantusic@dominio.com.br','(49)90080-9999');
insert into Socio values
(default,'6','Marilda Cleide','Rua Afonso Pinto','9657','Trais','Esplanada','Chapecó','SC','7542-456','2000-05-29','F','Casada','123,456,789-12','email3email@dominio.com.br','(49)94002-8922');
insert into Socio values
(default,'7','Joao dos Anzois','Rua das alegrias','1234','Fundos','São cristovão','Chapecó','SC','8902-123','1998-10-25','M','Solteiro','123,456,789-12','umemail@dominio.com.br','(49)98765-4321');
insert into Socio values
(default,'8','Maria Oliveira','Avenida Brasil','5678','Centro','Florianópolis','SC','88015-678','1990-05-15','F','Casada','234,567,890-23','maria.oliveira@email.com','(48)98765-1234');
insert into Socio values
(default,'9','Carlos Silva','Rua das Palmeiras','91011','Jardim das Flores','Joinville','SC','89210-456','1985-08-30','M','Divorciado','345,678,901-34','carlos.silva@email.com','(47)99876-4321');
insert into Socio values
(default,'10','Ana Costa','Rua dos Lírios','11213','Vila Nova','Itajaí','SC','88310-345','2000-03-20','F','Solteira','456,789,012-45','ana.costa@email.com','(47)96753-8765');
insert into Socio values
(default,'11','Ricardo Martins','Rua do Sol','14151','São João','Balneário Camboriú','SC','88330-567','1982-12-05','M','Casado','567,890,123-56','ricardo.martins@email.com','(47)99754-3210');
insert into Socio values
(default,'12','Fernanda Souza','Avenida das Nações','16171','Centro','São José','SC','88101-234','1995-07-10','F','Solteira','678,901,234-67','fernanda.souza@email.com','(48)99874-2109');

select * from Socio;

insert into Titulo values
(default,'1','2010-03-20','2010-04-02','1000.00','P','A');
insert into Titulo values
(default,'2','2011-05-11','2011-06-01','1000.00','P','A'),
(default,'3','2005-03-02','2005-04-01','800.00','P','A'),
(default,'4','2005-07-16','2005-08-01','800.00','R','A'),
(default,'5','2011-06-23','2011-07-01','1000.00','T','A'),
(default,'6','2012-11-05','2012-10-01','1200.00','P','A'),
(default,'7','2010-02-18','2010-03-01','900.00','T','A'),
(default,'8','2010-05-12','2010-06-01','900.00','J','A'),
(default,'9','2010-03-17','2010-04-01','900.00','P','A'),
(default,'10','2010-03-23','2010-04-01','900.00','R','A');
Select * from Titulo;

select * from boleto;
insert into boleto value
(default, '1', '200.00', '2024-03-15', '2024-03-10', 'J', '1234567890', '10.00', '1.00', '2024-03-10', '00', '00', '0'),
(default, '2', '900.00', '2024-03-15', '2024-03-10', 'T', '1234567891', '10.50', '1.10', '2024-03-10', '00', '00', '0'),
(default, '3', '600.00', '2024-03-15', '2024-03-10', 'S', '1234567892', '9.75', '0.90', '2024-03-10', '00', '00', '0'),
(default, '4', '300.00', '2024-03-15', '2024-03-10', 'P', '1234567893', '11.00', '1.20', '2024-03-10', '00', '00', '0'),
(default, '5', '700.00', '2024-03-15', '2024-03-10', 'J', '1234567894', '10.25', '1.05', '2024-03-10', '00', '00', '0'),
(default, '6', '500.00', '2024-03-15', '2024-03-10', 'T', '1234567895', '10.10', '1.00', '2024-03-10', '00', '00', '0'),
(default, '7', '100.00', '2024-03-15', '2024-03-10', 'S', '1234567896', '9.80', '0.95', '2024-03-10', '00', '00', '0'),
(default, '8', '220.00', '2024-03-15', '2024-03-10', 'P', '1234567897', '10.90', '1.15', '2024-03-10', '00', '00', '0'),
(default, '9', '800.00', '2024-03-15', '2024-03-10', 'J', '1234567898', '10.30', '1.08', '2024-03-10', '00', '00', '0'),
(default, '10', '990.00', '2024-03-15', '2024-03-10', 'T', '1234567899', '9.95', '0.98', '2024-03-10', '00', '00', '0'),
(default, '11', '120.00', '2024-03-15', '2024-03-10', 'S', '1234567800', '10.40', '1.12', '2024-03-10', '00', '00', '0'),
(default, '12', '450.00', '2024-03-15', '2024-03-10', 'P', '1234567801', '10.70', '1.18', '2024-03-10', '00', '00', '0');

select * from Socio;  
select * from Dependentes;

alter table Dependentes modify Estado_Dependentes varchar(2);

insert into Dependentes values
(default,'1', '1', 'Mathes Da Costa Pinto', '2010-01-08','123456789','Rua Pinto','Bandais','Chapecó','SC','90812-890','vancinquin@gmail.com','(49)124631-9182','S'); 


use pronatecclube;

select * from boleto;
select * from dependentes;
select * from graparente;
select * from profissoes;
select * from socio;

select * from titulo;

insert into Dependentes values
(default,'2', '2', 'Alesandra Alemão', '2001-06-24','25489637','Rua Alemão','Aquele','Chapecó','SC','81252-906','Alemãozin@gmail.com','(49)90028-9182','I');
insert into Dependentes values
(default,'3', '1', 'Rodrigo Faro', '2010-11-18','345675189','Rua Torres','Num Sei','São Paulo','SP','65443-081','11sabequal@gmail.com','(49)11199-0252','A');
insert into Dependentes values
(default,'4', '1', 'Gustavo lima', '2010-05-24','462893172','Rua Nereu','Cangascan','Rio de Janeiro','RJ','95232-890','mytindo69@gmail.com','(49)463141-9182','S');
insert into Dependentes values
(default,'5', '2', 'Nobru', '2012-12-03','641246124','Rua Cheche','Okaka','Floripa','SC','63254-632','vanghog@gmail.com','(49)124631-9182','S');


select * from dependentes;
use pronatecclube;
desc dependentes;

DELETE FROM dependentes where iddependentes = '2';

DELETE FROM dependentes where DataNasc_Dependentes = '2' limit 2 ;


select * from socio order by nome_socio;
select * from socio order by DataNasc_Socio;
select * from socio order by nome_socio, DataNasc_Socio;
select * from socio order by Cidade_Socio, Bairro_Socio;
select nome_socio, cidade_socio, sexo_socio, estCivil_socio from socio order by estCivil_socio;
select idSocio, nome_socio;

desc socio;

select * from boleto order by vlrpagto,datavmto_boleto;

desc boleto;
select * from titulo;
select * from boleto order by Titulo_idTitulo;
select * from boleto where Titulo_idTitulo = '1';

select * from boleto order by datavmto_boleto,datavmto_boleto;
select * from boleto where Titulo_idTitulo = '1' and datavmto_boleto;

select * from boleto where vlrpagto = 0 order by Titulo_idTitulo,datavmto_boleto;

select * from boleto where Titulo_idTitulo = '1' and datavmto_boleto;

select * from boleto where DataVcto_Boleto;

select * from m where VlrPagto='M' order by Tirulo_idTitulo,DataVcto_Boleto;

select * from boleto;

select * from titulo where Categoria_Titulo = ')';
select * from titulo;

select * from socio;

select * from socio where Nome_Socio like 'm%';

select * from socio where Nome_Socio like '%e';

select * from socio where Nome_Socio like '%m%';

select * from socio where Nome_Socio like '___o%';

select * from socio where Nome_Socio like '%ois';

select * from socio where Nome_Socio like '%a__o%';

select * from socio where Nome_Socio not like '%a%';

select * from socio where Nome_Socio not like 'Ma%';


select EstCivil_Socio from socio;

select distinct EstCivil_Socio from socio;

select Cidade_Socio from socio;

select distinct Cidade_Socio from socio;

select distinct Cidade_Socio from socio order by Cidade_Socio;

use pronatecclube;

select idTitulo, Socio_idSocio, nome_socio, DataDia_Titulo from titulo inner join socio on idsocio = socio_idsocio;

select * from titulo;

select idboleto, Titulo_idTitulo, idSocio, nome_socio, vlrpagto, datavmto_boleto from boleto inner join socio on Titulo_idTitulo = '1' and idsocio = '1' order by datavmto_boleto;

select * from boleto;

use pronatecclube;

select idTitulo, socio_idSocio, nome_socio, profissoes_idProfissoes, descri_profissao from Titulo inner join socio on socio = socio_idSocio inner join profissoes on idProfissoes = profissoes_i;


select idTitulo, socio_idSocio, nome_socio, nome_dfependente from Titulo inner join dependentes on Titulo_idTitulo ;

create view cidade1 as select idSocio, Nome_Socio, Cidade_Socio from socio;


select * from titulo;


alter view sci as select idSocio, Nome_Socio, idTitulo, DataInicio_Ttulo,Categoria_Titulo from socio inner join Titulo ;


create view dpd as select 



