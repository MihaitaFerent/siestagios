drop table if exists Disponibilidade ;
drop table if exists MediaEstabelecimento ;
drop table if exists EstagioAluno ;
drop table if exists EstabelecimentoProduto ;
drop table if exists Empresa_ramoDeAtividade ;
drop table if exists EmpresaLocalidade ;
drop table if exists ZonaTransporte ;
drop table if exists MeioDeTransporteLinha ;
drop table if exists FormadorDisciplina ;
drop table if exists EstabelecimentoHorario ;
drop table if exists ResponsavelTitulo ;
drop table if exists ResponsavelCargo ;
drop table if exists Utilizador ;
drop table if exists Aluno ;
drop table if exists Formador ;
drop table if exists Administrativo ;
drop table if exists Turma ;
drop table if exists Curso ;
drop table if exists Estagio ;
drop table if exists Estabelecimento ;
drop table if exists Empresa ;
drop table if exists ramoDeAtividade ;
drop table if exists Produto ;
drop table if exists Responsavel ;
drop table if exists Ano ;
drop table if exists Localidade ;
drop table if exists Zona ;
drop table if exists Transporte ;
drop table if exists Linha ;
drop table if exists MeioDeTransporte ;
drop table if exists Disciplina ;
drop table if exists HorarioFuncionamento ;
drop table if exists Titulo ;
drop table if exists Cargo ;
 
create table Disponibilidade
(
   Empresa_nrContribuinte_   Integer   not null,
   Ano_ano_   Integer   not null,
   disponibilidade   bit   null,
   numEstagiarios   Integer   null,
 
   constraint PK_Disponibilidade primary key (Empresa_nrContribuinte_, Ano_ano_)
);
 
create table MediaEstabelecimento
(
   Estabelecimento_id_estabelecimento_   Integer   not null,
   Ano_ano_   Integer   not null,
   Media   float   null,
 
   constraint PK_MediaEstabelecimento primary key (Estabelecimento_id_estabelecimento_, Ano_ano_)
);
 
create table EstagioAluno
(
   Aluno_id_utilizador_   Integer   not null,
   Estagio_id_estagio_   Integer   not null,
 
   constraint PK_EstagioAluno primary key (Aluno_id_utilizador_, Estagio_id_estagio_)
);
 
create table EstabelecimentoProduto
(
   Estabelecimento_id_estabelecimento_   Integer   not null,
   Produto_id_produto_   Integer   not null,
 
   constraint PK_EstabelecimentoProduto primary key (Estabelecimento_id_estabelecimento_, Produto_id_produto_)
);
 
create table Empresa_ramoDeAtividade
(
   Empresa_nrContribuinte_   Integer   not null,
   ramoDeAtividade_codigoCAE_   varchar(10)   not null,
 
   constraint PK_Empresa_ramoDeAtividade primary key (Empresa_nrContribuinte_, ramoDeAtividade_codigoCAE_)
);
 
create table EmpresaLocalidade
(
   Empresa_nrContribuinte_   Integer   not null,
   Localidade_codPostal_   varchar(10)   not null,
 
   constraint PK_EmpresaLocalidade primary key (Empresa_nrContribuinte_, Localidade_codPostal_)
);
 
create table ZonaTransporte
(
   Zona_Zona_ID_   integer   not null,
   Transporte_Transporte_ID_   integer   not null,
 
   constraint PK_ZonaTransporte primary key (Zona_Zona_ID_, Transporte_Transporte_ID_)
);
 
create table MeioDeTransporteLinha
(
   Linha_idLinha_   Integer   not null,
   MeioDeTransporte_idMeioDeTransporte_   Integer   not null,
 
   constraint PK_MeioDeTransporteLinha primary key (Linha_idLinha_, MeioDeTransporte_idMeioDeTransporte_)
);
 
create table FormadorDisciplina
(
   Formador_id_utilizador_   Integer   not null,
   Disciplina_idDisciplina_   Integer   not null,
 
   constraint PK_FormadorDisciplina primary key (Formador_id_utilizador_, Disciplina_idDisciplina_)
);
 
create table EstabelecimentoHorario
(
   Estabelecimento_id_estabelecimento_   Integer   not null,
   HorarioFuncionamento_HorarioFuncionamento_ID_   integer   not null,
 
   constraint PK_EstabelecimentoHorario primary key (Estabelecimento_id_estabelecimento_, HorarioFuncionamento_HorarioFuncionamento_ID_)
);
 
create table ResponsavelTitulo
(
   Responsavel_Estabelecimento_id_estabelecimento_   Integer   not null,
   Responsavel_id_responsavel_   Integer   not null,
   Titulo_idTitulo_   Integer   not null,
 
   constraint PK_ResponsavelTitulo primary key (Responsavel_Estabelecimento_id_estabelecimento_, Responsavel_id_responsavel_, Titulo_idTitulo_)
);
 
create table ResponsavelCargo
(
   Responsavel_Estabelecimento_id_estabelecimento_   Integer   not null,
   Responsavel_id_responsavel_   Integer   not null,
   Cargo_idCargo_   varchar(25)   not null,
 
   constraint PK_ResponsavelCargo primary key (Responsavel_Estabelecimento_id_estabelecimento_, Responsavel_id_responsavel_, Cargo_idCargo_)
);
 
create table Utilizador
(
   id_utilizador   Integer   not null,
   nome   varchar(50)   null,
   login   varchar(50)  unique null,
   password   varchar(50)   null,
 
   constraint PK_Utilizador primary key (id_utilizador)
);
 
create table Aluno
(
   Utilizador_id_utilizador   Integer   not null,
   Turma_Curso_codigo   varchar(10)   null,
   Turma_id_turma   Integer   null,
   Curso_codigo   varchar(10)   not null,
   id_utilizador   Integer   not null,
   numero   varchar(25)  unique null,
   observacoes   text   null,
 
   constraint PK_Aluno primary key (id_utilizador)
);
 
create table Formador
(
   Utilizador_id_utilizador   Integer   not null,
   Estagio_id_estagio   Integer   not null,
   id_utilizador   Integer   not null,
   numero   varchar(25)  unique null,
 
   constraint PK_Formador primary key (id_utilizador)
);
 
create table Administrativo
(
   Utilizador_id_utilizador   Integer   not null,
   id_utilizador   Integer   not null,
 
   constraint PK_Administrativo primary key (id_utilizador)
);
 
create table Turma
(
   Curso_codigo   varchar(10)   not null,
   Ano_ano   Integer   not null,
   id_turma   Integer   not null,
   sigla   varchar(10)   null,
 
   constraint PK_Turma primary key (Curso_codigo, id_turma)
);
 
create table Curso
(
   codigo   varchar(10)   not null,
   designacao   varchar(25)   null,
 
   constraint PK_Curso primary key (codigo)
);
 
create table Estagio
(
   Estabelecimento_id_estabelecimento   Integer   not null,
   id_estagio   Integer   not null,
   dataInicio   date   null,
   dataFim   date   null,
   notaEmpresa   Integer   null,
   notaEscola   Integer   null,
   notaProcura   Integer   null,
   notaRelatorio   Integer   null,
   notaFinal   float   null,
   classificacaoAluno   Integer   null,
 
   constraint PK_Estagio primary key (id_estagio)
);
 
create table Estabelecimento
(
   Empresa_nrContribuinte   Integer   null,
   Localidade_codPostal   varchar(10)   not null,
   id_estabelecimento   Integer   not null,
   nomeComercial   varchar(50)   null,
   morada   varchar(50)   null,
   telefone   varchar(15)   null,
   email   varchar(50)   null,
   foto   varchar(100)   null,
   dataFundacao   date   null,
   aceitouEstagiarios   bit   null,
   observacoes   text   null,
 
   constraint PK_Estabelecimento primary key (id_estabelecimento)
);
 
create table Empresa
(
   nrContribuinte   Integer   unique not null,
   firma   varchar(25)   null,
   moradaSede   varchar(50)   null,
   telefone   varchar(15)   null,
   email   varchar(50)   null,
   website   varchar(50)   null,
   observacoes   text   null,
 
   constraint PK_Empresa primary key (nrContribuinte)
);
 
create table ramoDeAtividade
(
   codigoCAE   varchar(10)   not null,
   descricao   varchar(50)   null,
 
   constraint PK_ramoDeAtividade primary key (codigoCAE)
);
 
create table Produto
(
   id_produto   Integer   not null,
   nome   varchar(50)   null,
   marca   varchar(25)   null,
 
   constraint PK_Produto primary key (id_produto)
);
 
create table Responsavel
(
   Estagio_id_estagio   Integer   not null,
   Estabelecimento_id_estabelecimento   Integer   not null,
   id_responsavel   Integer   not null,
   nome   varchar(25)   null,
   telefoneDireto   varchar(15)   null,
   telemovel   varchar(15)   null,
   email   varchar(50)   null,
   observacoes   text   null,
 
   constraint PK_Responsavel primary key (Estabelecimento_id_estabelecimento, id_responsavel)
);
 
create table Ano
(
   ano   Integer   not null,
 
   constraint PK_Ano primary key (ano)
);
 
create table Localidade
(
   codPostal   varchar(10)   not null,
   localidade   varchar(25)   null,
 
   constraint PK_Localidade primary key (codPostal)
);
 
create table Zona
(
   Localidade_codPostal   varchar(10)   not null,
   Zona_ID   integer   not null,
   designacao   varchar(25)   null,
   mapa   varchar(100)   null,
 
   constraint PK_Zona primary key (Zona_ID)
);
 
create table Transporte
(
   MeioDeTransporte_idMeioDeTransporte   Integer   not null,
   Transporte_ID   integer   not null,
   observacoes   text   null,
 
   constraint PK_Transporte primary key (Transporte_ID)
);
 
create table Linha
(
   idLinha   Integer   not null,
   nomeLinha   varchar(25)   null,
 
   constraint PK_Linha primary key (idLinha)
);
 
create table MeioDeTransporte
(
   idMeioDeTransporte   Integer   not null,
   nomeTransporte   varchar(25)   null,
 
   constraint PK_MeioDeTransporte primary key (idMeioDeTransporte)
);
 
create table Disciplina
(
   idDisciplina   Integer   not null,
   nome   varchar(25)   null,
 
   constraint PK_Disciplina primary key (idDisciplina)
);
 
create table HorarioFuncionamento
(
   HorarioFuncionamento_ID   integer   not null,
   Abertura   time   null,
   Fechamento   time   null,
   diaDaSemana   varchar(25)   null,
 
   constraint PK_HorarioFuncionamento primary key (HorarioFuncionamento_ID)
);
 
create table Titulo
(
   idTitulo   Integer   not null,
   Nome   varchar(25)   null,
 
   constraint PK_Titulo primary key (idTitulo)
);
 
create table Cargo
(
   idCargo   varchar(25)   not null,
   Nome   varchar(25)   null,
 
   constraint PK_Cargo primary key (idCargo)
);
 
alter table Disponibilidade
   add constraint FK_Empresa_Disponibilidade_Ano_ foreign key (Empresa_nrContribuinte_)
   references Empresa(nrContribuinte)
   on delete cascade
   on update cascade
; 
alter table Disponibilidade
   add constraint FK_Ano_Disponibilidade_Empresa_ foreign key (Ano_ano_)
   references Ano(ano)
   on delete cascade
   on update cascade
;
 
alter table MediaEstabelecimento
   add constraint FK_Estabelecimento_MediaEstabelecimento_Ano_ foreign key (Estabelecimento_id_estabelecimento_)
   references Estabelecimento(id_estabelecimento)
   on delete cascade
   on update cascade
; 
alter table MediaEstabelecimento
   add constraint FK_Ano_MediaEstabelecimento_Estabelecimento_ foreign key (Ano_ano_)
   references Ano(ano)
   on delete cascade
   on update cascade
;
 
alter table EstagioAluno
   add constraint FK_Aluno_EstagioAluno_Estagio_ foreign key (Aluno_id_utilizador_)
   references Aluno(id_utilizador)
   on delete cascade
   on update cascade
; 
alter table EstagioAluno
   add constraint FK_Estagio_EstagioAluno_Aluno_ foreign key (Estagio_id_estagio_)
   references Estagio(id_estagio)
   on delete cascade
   on update cascade
;
 
alter table EstabelecimentoProduto
   add constraint FK_Estabelecimento_EstabelecimentoProduto_Produto_ foreign key (Estabelecimento_id_estabelecimento_)
   references Estabelecimento(id_estabelecimento)
   on delete cascade
   on update cascade
; 
alter table EstabelecimentoProduto
   add constraint FK_Produto_EstabelecimentoProduto_Estabelecimento_ foreign key (Produto_id_produto_)
   references Produto(id_produto)
   on delete cascade
   on update cascade
;
 
alter table Empresa_ramoDeAtividade
   add constraint FK_Empresa_Empresa_ramoDeAtividade_ramoDeAtividade_ foreign key (Empresa_nrContribuinte_)
   references Empresa(nrContribuinte)
   on delete cascade
   on update cascade
; 
alter table Empresa_ramoDeAtividade
   add constraint FK_ramoDeAtividade_Empresa_ramoDeAtividade_Empresa_ foreign key (ramoDeAtividade_codigoCAE_)
   references ramoDeAtividade(codigoCAE)
   on delete cascade
   on update cascade
;
 
alter table EmpresaLocalidade
   add constraint FK_Empresa_EmpresaLocalidade_Localidade_ foreign key (Empresa_nrContribuinte_)
   references Empresa(nrContribuinte)
   on delete cascade
   on update cascade
; 
alter table EmpresaLocalidade
   add constraint FK_Localidade_EmpresaLocalidade_Empresa_ foreign key (Localidade_codPostal_)
   references Localidade(codPostal)
   on delete cascade
   on update cascade
;
 
alter table ZonaTransporte
   add constraint FK_Zona_ZonaTransporte_Transporte_ foreign key (Zona_Zona_ID_)
   references Zona(Zona_ID)
   on delete cascade
   on update cascade
; 
alter table ZonaTransporte
   add constraint FK_Transporte_ZonaTransporte_Zona_ foreign key (Transporte_Transporte_ID_)
   references Transporte(Transporte_ID)
   on delete cascade
   on update cascade
;
 
alter table MeioDeTransporteLinha
   add constraint FK_Linha_MeioDeTransporteLinha_MeioDeTransporte_ foreign key (Linha_idLinha_)
   references Linha(idLinha)
   on delete cascade
   on update cascade
; 
alter table MeioDeTransporteLinha
   add constraint FK_MeioDeTransporte_MeioDeTransporteLinha_Linha_ foreign key (MeioDeTransporte_idMeioDeTransporte_)
   references MeioDeTransporte(idMeioDeTransporte)
   on delete cascade
   on update cascade
;
 
alter table FormadorDisciplina
   add constraint FK_Formador_FormadorDisciplina_Disciplina_ foreign key (Formador_id_utilizador_)
   references Formador(id_utilizador)
   on delete cascade
   on update cascade
; 
alter table FormadorDisciplina
   add constraint FK_Disciplina_FormadorDisciplina_Formador_ foreign key (Disciplina_idDisciplina_)
   references Disciplina(idDisciplina)
   on delete cascade
   on update cascade
;
 
alter table EstabelecimentoHorario
   add constraint FK_Estabelecimento_EstabelecimentoHorario_HorarioFuncionamento_ foreign key (Estabelecimento_id_estabelecimento_)
   references Estabelecimento(id_estabelecimento)
   on delete cascade
   on update cascade
; 
alter table EstabelecimentoHorario
   add constraint FK_HorarioFuncionamento_EstabelecimentoHorario_Estabelecimento_ foreign key (HorarioFuncionamento_HorarioFuncionamento_ID_)
   references HorarioFuncionamento(HorarioFuncionamento_ID)
   on delete cascade
   on update cascade
;
 
alter table ResponsavelTitulo
   add constraint FK_Responsavel_ResponsavelTitulo_Titulo_ foreign key (Responsavel_Estabelecimento_id_estabelecimento_, Responsavel_id_responsavel_)
   references Responsavel(Estabelecimento_id_estabelecimento, id_responsavel)
   on delete cascade
   on update cascade
; 
alter table ResponsavelTitulo
   add constraint FK_Titulo_ResponsavelTitulo_Responsavel_ foreign key (Titulo_idTitulo_)
   references Titulo(idTitulo)
   on delete cascade
   on update cascade
;
 
alter table ResponsavelCargo
   add constraint FK_Responsavel_ResponsavelCargo_Cargo_ foreign key (Responsavel_Estabelecimento_id_estabelecimento_, Responsavel_id_responsavel_)
   references Responsavel(Estabelecimento_id_estabelecimento, id_responsavel)
   on delete cascade
   on update cascade
; 
alter table ResponsavelCargo
   add constraint FK_Cargo_ResponsavelCargo_Responsavel_ foreign key (Cargo_idCargo_)
   references Cargo(idCargo)
   on delete cascade
   on update cascade
;
 
 
alter table Aluno
   add constraint FK_Aluno_Utilizador foreign key (Utilizador_id_utilizador)
   references Utilizador(id_utilizador)
   on delete cascade
   on update cascade
; 
alter table Aluno
   add constraint FK_Aluno_noname_Turma foreign key (Turma_Curso_codigo, Turma_id_turma)
   references Turma(Curso_codigo, id_turma)
   on delete set null
   on update cascade
; 
alter table Aluno
   add constraint FK_Aluno_noname_Curso foreign key (Curso_codigo)
   references Curso(codigo)
   on delete restrict
   on update cascade
;
 
alter table Formador
   add constraint FK_Formador_Utilizador foreign key (Utilizador_id_utilizador)
   references Utilizador(id_utilizador)
   on delete cascade
   on update cascade
; 
alter table Formador
   add constraint FK_Formador_noname_Estagio foreign key (Estagio_id_estagio)
   references Estagio(id_estagio)
   on delete restrict
   on update cascade
;
 
alter table Administrativo
   add constraint FK_Administrativo_Utilizador foreign key (Utilizador_id_utilizador)
   references Utilizador(id_utilizador)
   on delete cascade
   on update cascade
;
 
alter table Turma
   add constraint FK_Turma_noname_Curso foreign key (Curso_codigo)
   references Curso(codigo)
   on delete cascade
   on update cascade
; 
alter table Turma
   add constraint FK_Turma_noname_Ano foreign key (Ano_ano)
   references Ano(ano)
   on delete restrict
   on update cascade
;
 
 
alter table Estagio
   add constraint FK_Estagio_noname_Estabelecimento foreign key (Estabelecimento_id_estabelecimento)
   references Estabelecimento(id_estabelecimento)
   on delete restrict
   on update cascade
;
 
alter table Estabelecimento
   add constraint FK_Estabelecimento_noname_Empresa foreign key (Empresa_nrContribuinte)
   references Empresa(nrContribuinte)
   on delete set null
   on update cascade
; 
alter table Estabelecimento
   add constraint FK_Estabelecimento_noname_Localidade foreign key (Localidade_codPostal)
   references Localidade(codPostal)
   on delete restrict
   on update cascade
;
 
 
 
 
alter table Responsavel
   add constraint FK_Responsavel_noname_Estagio foreign key (Estagio_id_estagio)
   references Estagio(id_estagio)
   on delete restrict
   on update cascade
; 
alter table Responsavel
   add constraint FK_Responsavel_noname_Estabelecimento foreign key (Estabelecimento_id_estabelecimento)
   references Estabelecimento(id_estabelecimento)
   on delete cascade
   on update cascade
;
 
 
 
alter table Zona
   add constraint FK_Zona_noname_Localidade foreign key (Localidade_codPostal)
   references Localidade(codPostal)
   on delete restrict
   on update cascade
;
 
alter table Transporte
   add constraint FK_Transporte_noname_MeioDeTransporte foreign key (MeioDeTransporte_idMeioDeTransporte)
   references MeioDeTransporte(idMeioDeTransporte)
   on delete restrict
   on update cascade
;
 
 
 
 
 
 
 
