create database hospital_db
go

use hospital_db
go

/*criação das tabelas*/
create table hospital(
	cnpj varchar(14) not null,
	nome varchar(100) not null,
	endereco_cep varchar(8) not null,
	endereco_cidade varchar(80) not null,
	endereco_estado varchar(2) not null,
	endereco_rua varchar(45) not null,
	endereco_bairro varchar(45) not null,
	endereco_numero int not null,
	telefone varchar(10) not null,
	Constraint pk_hospital primary key (cnpj)
	);

create table pessoa(
	cpf varchar(11) not null,
	nome varchar(100) not null,
	cns varchar(20) not null,
	data_nascimento date not null,
	sexo char(1) not null,
	cor varchar(45) not null,
	endereco_cep varchar(8) not null,
	endereco_cidade varchar(80) not null,
	endereco_estado varchar(2) not null,
	endereco_rua varchar(45) not null,
	endereco_bairro varchar(45) not null,
	endereco_numero int not null,
	telefone varchar(10) not null,
	pessoa_cpf varchar(11) not null,
	Constraint pk_pessoa primary key(cpf),
	Constraint fk_pessoa foreign key(pessoa_cpf) references pessoa(cpf)
	);

create table consulta(
	cod_consulta int not null,
	data date not null,
	hora time not null,
	diagnostico varchar(2000) not null,
	sintomas varchar(2000) not null,
	pessoa_cpf varchar(11) not null,
	consulta_cod_consulta int not null,
	hospital_cnpj varchar(14) not null,
	Constraint pk_consulta primary key(cod_consulta),
	Constraint fk_consulta_pessoa foreign key(pessoa_cpf) references pessoa(cpf),
	Constraint fk_consulta_hospital foreign key(hospital_cnpj) references hospital(cnpj),
	Constraint fk_consulta foreign key(consulta_cod_consulta) references consulta(cod_consulta)
    );

create table receita(
	consulta_cod_consulta int not null,
	data date not null,
	hora time not null,
	descricao varchar(2000)not null,
	Constraint pk_receita_data primary key(data, hora, consulta_cod_consulta),
	Constraint fk_receita_consulta foreign key (consulta_cod_consulta) references consulta(cod_consulta)
	);

create table funcionario(
	data_inicio date not null,
	horas_plantao int not null,
	cart_trab varchar(100) not null,
	pessoa_cpf varchar(11) not null,
	hospital_cnpj varchar(14) not null,
	Constraint pk_funcionario_pessoa primary key (pessoa_cpf),
	Constraint fk_funcionario_pessoa foreign key (pessoa_cpf) references pessoa(cpf),
	Constraint fk_funcionario_hospital foreign key (hospital_cnpj) references hospital(cnpj)
	);

create table enfermeiro (
	funcionario_pessoa_cpf varchar(11) not null,
	constraint pk_enfermeiro primary key(funcionario_pessoa_cpf),
	constraint fk_enfermeiro foreign key(funcionario_pessoa_cpf) references funcionario(pessoa_cpf)
	);

create table funcionario_consulta (
	consulta_cod_consulta int not null,
	funcionario_pessoa_cpf varchar(11) not null,
	data date not null,
	hora time not null,
	Constraint pk_funcionario_consulta_pessoa primary key (consulta_cod_consulta, funcionario_pessoa_cpf),
	Constraint fk_funcionario_consulta_consulta foreign key (consulta_cod_consulta) references consulta(cod_consulta),
	Constraint fk_funcionario_consulta_pessoa foreign key (funcionario_pessoa_cpf) references funcionario(pessoa_cpf)
	);

create table internacao (
	cod_internacao int not null,
	data date not null,
	hora time not null,
	leito int not null,
	diagnostico_inicial varchar(2000) not null,
	diagnostico_final varchar(2000) not null,
	dias_permanencia int not null,
	tratamento varchar(2000) not null,
	hospital_cnpj varchar(14) not null,
	consulta_cod_consulta int not null,
	constraint pk_internacao primary key(cod_internacao),
	constraint fk_internacao_consulta foreign key (consulta_cod_consulta) references consulta(cod_consulta),
	constraint fk_internacao_hospital foreign key (hospital_cnpj) references hospital(cnpj)
	);

create table evolucao (
	internacao_cod_internacao int not null,
	data date not null,
	hora time not null,
	evolucao varchar(2000) not null,
	constraint pk_evolucao primary key(internacao_cod_internacao, data, hora),
	constraint fk_evolucao foreign key(internacao_cod_internacao) references internacao(cod_internacao)
	);

create table secretaria (
	funcionario_pessoa_cpf varchar(11) not null,
	constraint pk_secretaria primary key(funcionario_pessoa_cpf),
	constraint fk_secretaria_funcionario foreign key(funcionario_pessoa_cpf) references funcionario(pessoa_cpf)
	);

create table exame (
	consulta_cod_consulta int not null,
	data date not null,
	hora time not null,
	descricao varchar(2000) not null,
	diagnostico varchar(2000) not null,
	constraint pk_exame primary key (consulta_cod_consulta, data, hora),
	constraint fk_exame_consulta foreign key(consulta_cod_consulta) references consulta(cod_consulta)
	);

create table medico (
	funcionario_pessoa_cpf varchar(11) not null,
	especializacao varchar(200) not null,
	crm int not null,
	constraint pk_medico primary key(funcionario_pessoa_cpf),
	constraint fk_medico_funcionario foreign key (funcionario_pessoa_cpf) references funcionario(pessoa_cpf)
	);

create table balanco (
	internacao_cod_internacao int not null,
	data date not null,
	hora time not null,
	endoven_liq varchar(2000) not null,
	oral_liq varchar(2000) not null,
	diurese_liq varchar(2000) not null,
	outros_liq varchar(2000) not null,
	balanco_liq varchar(2000) not null,
	adm_sangue varchar(2000) not null,
	perda_sangue varchar(2000) not null,
	freq_card varchar(2000) not null,
	ta varchar(2000) not null,
	pvc varchar(2000) not null,
	temperatura varchar(2000) not null,
	pulmoes varchar(2000) not null, 
	constraint pk_balanco primary key(internacao_cod_internacao, data, hora),
	constraint fk_balanco_internacao foreign key(internacao_cod_internacao) references internacao(cod_internacao)
	);

/*Exercícios*/

/*Exercício 1*/
select P.nome as Nome, P.cpf as CPF, P.data_nascimento as Data_de_Nascimento
from pessoa as P left join medico as M 
on M.funcionario_pessoa_cpf = P.cpf 
left join secretaria as S 
on S.funcionario_pessoa_cpf = P.cpf
order by CPF;

/*Exercício 2*/
select P.cpf as CPF, P.nome as Nome, C.cod_consulta as CodigoDaConsulta, C.data as DataDaConsulta, C.diagnostico as Diagnostico
from pessoa as P inner join funcionario as F
on P.cpf = F.pessoa_cpf
inner join consulta as C
on P.cpf = C.pessoa_cpf
inner join enfermeiro as E
on F.pessoa_cpf = E.funcionario_pessoa_cpf
inner join medico as M
on M.funcionario_pessoa_cpf = F.pessoa_cpf
where C.pessoa_cpf = M.funcionario_pessoa_cpf or C.pessoa_cpf = E.funcionario_pessoa_cpf; 

/*Exercício 3*/
select P.cpf as CPF, P.nome as Nome, C.diagnostico as Diagnostico, I.cod_internacao as CodigoDeinternacao, Year(I.data) as AnoDeInternacao
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
inner join internacao as I
on C.cod_consulta = I.consulta_cod_consulta
where Year(I.data) = Year(getdate()) and Year(I.data) = (Year(getdate()) - 1)
order by P.cpf;

/*Exercício 5*/
select P.cpf as CPF, P.nome as Nome, C.diagnostico as Diagnostico
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
where C.diagnostico like '%diarreia%' and C.diagnostico like '%febre%'
order by Nome;

/*Exercício 6*/
select P.cpf as CPF, P.nome as Nome, C.diagnostico as Diagnostico, C.data as DataDaConsulta, C.cod_consulta as CodigoDaConsulta
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
where Month(data) = month(getdate()) and Year(data) = Year(GETDATE());

/*Exercício 10*/
select P.cpf as CPF, P.nome as Nome, C.cod_consulta as CodigoDeConsulta, I.cod_internacao as CodigoDeInternacao, I.diagnostico_inicial as DiagnosticoInicial, I.diagnostico_final as DiagnosticoFinal
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
inner join internacao as I
on C.cod_consulta = I.consulta_cod_consulta
where I.diagnostico_final = I.diagnostico_inicial
group by P.cpf, P.nome, C.cod_consulta, I.cod_internacao, I.diagnostico_final, I.diagnostico_inicial;

/*Exercício 11*/
select P.cpf as CPF, P.nome as Nome, C.cod_consulta as CodigoDeConsulta, I.cod_internacao as CodigoDeInternacao, I.diagnostico_inicial as DiagnosticoInicial, I.diagnostico_final as DiagnosticoFinal
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
inner join internacao as I
on C.cod_consulta = I.consulta_cod_consulta
where I.diagnostico_final != I.diagnostico_inicial
group by P.cpf, P.nome, C.cod_consulta, I.cod_internacao, I.diagnostico_final, I.diagnostico_inicial;

/*Exercício 14*/
create procedure buscar_medico
@CampoBusca varchar(35)
as
select P.nome as Paciente, @CampoBusca as Medico, FC.data as DataDaConsulta
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
inner join funcionario as F
on P.cpf = F.pessoa_cpf
inner join funcionario_consulta as FC
on F.pessoa_cpf = FC.funcionario_pessoa_cpf
inner join medico as M
on M.funcionario_pessoa_cpf = F.pessoa_cpf
where P.nome = @CampoBusca and P.cpf = F.pessoa_cpf and F.pessoa_cpf = M.funcionario_pessoa_cpf
and F.pessoa_cpf = FC.funcionario_pessoa_cpf and P.cpf = C.pessoa_cpf and C.cod_consulta = FC.consulta_cod_consulta;

/*Exercício 16*/
create procedure buscar_prontuario
@datainicio date, @datatermino date
as
select P.nome as Nome, P.cpf as CPF, C.data as Data
from pessoa as P inner join consulta as C
on P.cpf = C.pessoa_cpf
where P.cpf = C.pessoa_cpf and C.data between @datainicio and @datatermino
order by P.cpf;

