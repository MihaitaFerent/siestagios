-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 02-Nov-2025 às 18:15
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: siestagios-60
--

-- --------------------------------------------------------

--
-- Estrutura da tabela administrativo
--

CREATE TABLE administrativo (
  Utilizador_id_utilizador int(11) NOT NULL,
  id_utilizador int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela administrativo
--

INSERT INTO administrativo (Utilizador_id_utilizador, id_utilizador) VALUES
(1, 1),
(3, 3);

-- --------------------------------------------------------

--
-- Estrutura da tabela aluno
--

CREATE TABLE aluno (
  Utilizador_id_utilizador int(11) NOT NULL,
  Turma_Curso_codigo varchar(10) DEFAULT NULL,
  Turma_id_turma int(11) DEFAULT NULL,
  Curso_codigo varchar(10) NOT NULL,
  id_utilizador int(11) NOT NULL,
  numero varchar(25) DEFAULT NULL,
  observacoes text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela aluno
--

INSERT INTO aluno (Utilizador_id_utilizador, Turma_Curso_codigo, Turma_id_turma, Curso_codigo, id_utilizador, numero, observacoes) VALUES
(6, 'EI', 6, 'EI', 6, '129871', 'Aluno de EI'),
(7, 'EI', 6, 'EI', 7, '129869', 'Aluno de EI'),
(8, 'EI', 6, 'EI', 8, '129835', 'Aluno de LEI'),
(9, 'EI', 1, 'EI', 9, '129833', 'Aluno de EI'),
(10, 'F', 5, 'F', 10, 'a152123', 'Aluno de Farmácia');

-- --------------------------------------------------------

--
-- Estrutura da tabela ano
--

CREATE TABLE ano (
  ano int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela ano
--

INSERT INTO ano (ano) VALUES
(1),
(2),
(3);

-- --------------------------------------------------------

--
-- Estrutura da tabela cargo
--

CREATE TABLE cargo (
  idCargo varchar(25) NOT NULL,
  Nome varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela cargo
--

INSERT INTO cargo (idCargo, Nome) VALUES
('1', 'Gerente de Loja'),
('2', 'Diretor de RH'),
('3', 'Diretor');

-- --------------------------------------------------------

--
-- Estrutura da tabela curso
--

CREATE TABLE curso (
  codigo varchar(10) NOT NULL,
  designacao varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela curso
--

INSERT INTO curso (codigo, designacao) VALUES
('EC', 'Engenharia Civil'),
('EI', 'Engenharia Informática'),
('F', 'Farmácia'),
('MD', 'Medicina Dentária');

-- --------------------------------------------------------

--
-- Estrutura da tabela disciplina
--

CREATE TABLE disciplina (
  idDisciplina int(11) NOT NULL,
  nome varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela disciplina
--

INSERT INTO disciplina (idDisciplina, nome) VALUES
(1, 'Bases de Dados'),
(2, 'Introducao à Programação'),
(3, 'Cálculo I'),
(4, 'Álgebra Linear');

-- --------------------------------------------------------

--
-- Estrutura da tabela disponibilidade
--

CREATE TABLE disponibilidade (
  Empresa_nrContribuinte_ int(11) NOT NULL,
  Ano_ano_ int(11) NOT NULL,
  disponibilidade bit(1) DEFAULT NULL,
  numEstagiarios int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela disponibilidade
--

INSERT INTO disponibilidade (Empresa_nrContribuinte_, Ano_ano_, disponibilidade, numEstagiarios) VALUES
(500123456, 2, b'1', 13),
(500123456, 3, b'0', 0),
(500987654, 1, b'1', 22);

-- --------------------------------------------------------

--
-- Estrutura da tabela empresa
--

CREATE TABLE empresa (
  nrContribuinte int(11) NOT NULL,
  firma varchar(25) DEFAULT NULL,
  moradaSede varchar(50) DEFAULT NULL,
  telefone varchar(15) DEFAULT NULL,
  email varchar(50) DEFAULT NULL,
  website varchar(50) DEFAULT NULL,
  observacoes text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela empresa
--

INSERT INTO empresa (nrContribuinte, firma, moradaSede, telefone, email, website, observacoes) VALUES
(500123456, 'Tech Solutions, SA', 'Av. da República, 10', '210123456', 'geral@techsolutions.pt', 'techsolutions.pt', 'Empresa de IT em Lisboa'),
(500987654, 'Consultoria Porto', 'Rua Sá da Bandeira', '220123456', 'geral@consultoriaporto.pt', 'consultoriaporto.pt', 'Empresa de Consultoria no Porto');

-- --------------------------------------------------------

--
-- Estrutura da tabela empresalocalidade
--

CREATE TABLE empresalocalidade (
  Empresa_nrContribuinte_ int(11) NOT NULL,
  Localidade_codPostal_ varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela empresalocalidade
--

INSERT INTO empresalocalidade (Empresa_nrContribuinte_, Localidade_codPostal_) VALUES
(500123456, '1700-001'),
(500987654, '4000-001');

-- --------------------------------------------------------

--
-- Estrutura da tabela empresa_ramodeatividade
--

CREATE TABLE empresa_ramodeatividade (
  Empresa_nrContribuinte_ int(11) NOT NULL,
  ramoDeAtividade_codigoCAE_ varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela empresa_ramodeatividade
--

INSERT INTO empresa_ramodeatividade (Empresa_nrContribuinte_, ramoDeAtividade_codigoCAE_) VALUES
(500123456, '62010'),
(500123456, '62020'),
(500987654, '56101');

-- --------------------------------------------------------

--
-- Estrutura da tabela estabelecimento
--

CREATE TABLE estabelecimento (
  Empresa_nrContribuinte int(11) DEFAULT NULL,
  Localidade_codPostal varchar(10) NOT NULL,
  id_estabelecimento int(11) NOT NULL,
  nomeComercial varchar(50) DEFAULT NULL,
  morada varchar(50) DEFAULT NULL,
  telefone varchar(15) DEFAULT NULL,
  email varchar(50) DEFAULT NULL,
  foto varchar(100) DEFAULT NULL,
  dataFundacao date DEFAULT NULL,
  aceitouEstagiarios bit(1) DEFAULT NULL,
  observacoes text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela estabelecimento
--

INSERT INTO estabelecimento (Empresa_nrContribuinte, Localidade_codPostal, id_estabelecimento, nomeComercial, morada, telefone, email, foto, dataFundacao, aceitouEstagiarios, observacoes) VALUES
(500123456, '1700-001', 1, 'Tech Solutions - Sede Lisboa', 'Av. da República, 10', '210123456', 'sede.lisboa@techsolutions.pt', NULL, '2010-01-15', b'1', 'Observações Sede Lisboa'),
(500987654, '4000-001', 2, 'Consultoria Porto - Sede', 'Rua Sá da Bandeira, 15', '220123456', 'sede.porto@consultoriaporto.pt', NULL, '2015-05-20', b'1', 'Observações Sede Porto');

-- --------------------------------------------------------

--
-- Estrutura da tabela estabelecimentohorario
--

CREATE TABLE estabelecimentohorario (
  Estabelecimento_id_estabelecimento_ int(11) NOT NULL,
  HorarioFuncionamento_HorarioFuncionamento_ID_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela estabelecimentohorario
--

INSERT INTO estabelecimentohorario (Estabelecimento_id_estabelecimento_, HorarioFuncionamento_HorarioFuncionamento_ID_) VALUES
(1, 1),
(1, 3),
(2, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela estabelecimentoproduto
--

CREATE TABLE estabelecimentoproduto (
  Estabelecimento_id_estabelecimento_ int(11) NOT NULL,
  Produto_id_produto_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela estabelecimentoproduto
--

INSERT INTO estabelecimentoproduto (Estabelecimento_id_estabelecimento_, Produto_id_produto_) VALUES
(1, 1),
(1, 2),
(1, 6);

-- --------------------------------------------------------

--
-- Estrutura da tabela estagio
--

CREATE TABLE estagio (
  Estabelecimento_id_estabelecimento int(11) NOT NULL,
  id_estagio int(11) NOT NULL,
  dataInicio date DEFAULT NULL,
  dataFim date DEFAULT NULL,
  notaEmpresa int(11) DEFAULT NULL,
  notaEscola int(11) DEFAULT NULL,
  notaProcura int(11) DEFAULT NULL,
  notaRelatorio int(11) DEFAULT NULL,
  notaFinal float DEFAULT NULL,
  classificacaoAluno int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela estagio
--

INSERT INTO estagio (Estabelecimento_id_estabelecimento, id_estagio, dataInicio, dataFim, notaEmpresa, notaEscola, notaProcura, notaRelatorio, notaFinal, classificacaoAluno) VALUES
(1, 1, '2025-06-01', '2025-07-31', 18, 17, 16, 18, 17.25, 5),
(2, 2, '2025-07-01', '2025-08-31', 16, 17, 17, 17, 16.75, 4);

-- --------------------------------------------------------

--
-- Estrutura da tabela estagioaluno
--

CREATE TABLE estagioaluno (
  Aluno_id_utilizador_ int(11) NOT NULL,
  Estagio_id_estagio_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela estagioaluno
--

INSERT INTO estagioaluno (Aluno_id_utilizador_, Estagio_id_estagio_) VALUES
(6, 1),
(10, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela formador
--

CREATE TABLE formador (
  Utilizador_id_utilizador int(11) NOT NULL,
  Estagio_id_estagio int(11) DEFAULT NULL,
  id_utilizador int(11) NOT NULL,
  numero varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela formador
--

INSERT INTO formador (Utilizador_id_utilizador, Estagio_id_estagio, id_utilizador, numero) VALUES
(4, 1, 4, 'F002'),
(5, 2, 5, 'F001');

-- --------------------------------------------------------

--
-- Estrutura da tabela formadordisciplina
--

CREATE TABLE formadordisciplina (
  Formador_id_utilizador_ int(11) NOT NULL,
  Disciplina_idDisciplina_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela formadordisciplina
--

INSERT INTO formadordisciplina (Formador_id_utilizador_, Disciplina_idDisciplina_) VALUES
(4, 4),
(5, 1),
(5, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela horariofuncionamento
--

CREATE TABLE horariofuncionamento (
  HorarioFuncionamento_ID int(11) NOT NULL,
  Abertura time DEFAULT NULL,
  Fechamento time DEFAULT NULL,
  diaDaSemana varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela horariofuncionamento
--

INSERT INTO horariofuncionamento (HorarioFuncionamento_ID, Abertura, Fechamento, diaDaSemana) VALUES
(1, '09:00:00', '18:00:00', 'Segunda-Feira'),
(2, '10:00:00', '19:00:00', 'Sexta-Feira'),
(3, '13:00:00', '20:00:00', 'Domingo');

-- --------------------------------------------------------

--
-- Estrutura da tabela linha
--

CREATE TABLE linha (
  idLinha int(11) NOT NULL,
  nomeLinha varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela linha
--

INSERT INTO linha (idLinha, nomeLinha) VALUES
(1, 'Linha Amarela'),
(2, 'Linha Vermelha'),
(3, '728'),
(4, 'Sintra'),
(5, '731');

-- --------------------------------------------------------

--
-- Estrutura da tabela localidade
--

CREATE TABLE localidade (
  codPostal varchar(10) NOT NULL,
  localidade varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela localidade
--

INSERT INTO localidade (codPostal, localidade) VALUES
('1700-001', 'Lisboa'),
('2500-001', 'Caldas da Rainha'),
('2900-001', 'Setúbal'),
('4000-001', 'Porto');

-- --------------------------------------------------------

--
-- Estrutura da tabela mediaestabelecimento
--

CREATE TABLE mediaestabelecimento (
  Estabelecimento_id_estabelecimento_ int(11) NOT NULL,
  Ano_ano_ int(11) NOT NULL,
  Media float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela mediaestabelecimento
--

INSERT INTO mediaestabelecimento (Estabelecimento_id_estabelecimento_, Ano_ano_, Media) VALUES
(1, 1, 4.5),
(2, 2, 4.25);

-- --------------------------------------------------------

--
-- Estrutura da tabela meiodetransporte
--

CREATE TABLE meiodetransporte (
  idMeioDeTransporte int(11) NOT NULL,
  nomeTransporte varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela meiodetransporte
--

INSERT INTO meiodetransporte (idMeioDeTransporte, nomeTransporte) VALUES
(1, 'Metro'),
(2, 'Autocarro Carris'),
(3, 'Comboio CP');

-- --------------------------------------------------------

--
-- Estrutura da tabela meiodetransportelinha
--

CREATE TABLE meiodetransportelinha (
  Linha_idLinha_ int(11) NOT NULL,
  MeioDeTransporte_idMeioDeTransporte_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela meiodetransportelinha
--

INSERT INTO meiodetransportelinha (Linha_idLinha_, MeioDeTransporte_idMeioDeTransporte_) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela produto
--

CREATE TABLE produto (
  id_produto int(11) NOT NULL,
  nome varchar(50) DEFAULT NULL,
  marca varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela produto
--

INSERT INTO produto (id_produto, nome, marca) VALUES
(1, 'Computador Portátil', 'Worten'),
(2, 'IPhone 8 PRO', 'Apple'),
(3, 'Carteira de Couro', 'Cavalinho'),
(4, 'Vinho Tinto', 'Quinta da Leda Douro'),
(5, 'Conserva de Atum', 'Continente'),
(6, 'Limpeza de Computador', 'Chip7'),
(7, 'Cerveja', 'Sagres');

-- --------------------------------------------------------

--
-- Estrutura da tabela ramodeatividade
--

CREATE TABLE ramodeatividade (
  codigoCAE varchar(10) NOT NULL,
  descricao varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela ramodeatividade
--

INSERT INTO ramodeatividade (codigoCAE, descricao) VALUES
('56101', 'Restaurantes tipo tradicional'),
('62010', 'Actividades de programação informática'),
('62020', 'Atividades de consultoria em informática');

-- --------------------------------------------------------

--
-- Estrutura da tabela responsavel
--

CREATE TABLE responsavel (
  Estagio_id_estagio int(11) NOT NULL,
  Estabelecimento_id_estabelecimento int(11) NOT NULL,
  id_responsavel int(11) NOT NULL,
  nome varchar(25) DEFAULT NULL,
  telefoneDireto varchar(15) DEFAULT NULL,
  telemovel varchar(15) DEFAULT NULL,
  email varchar(50) DEFAULT NULL,
  observacoes text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela responsavel
--

INSERT INTO responsavel (Estagio_id_estagio, Estabelecimento_id_estabelecimento, id_responsavel, nome, telefoneDireto, telemovel, email, observacoes) VALUES
(1, 1, 1, 'Rui Mendes', '210123457', '910123456', 'rui.mendes@techsolutions.pt', 'Responsável Sede Lisboa'),
(2, 2, 2, 'Carla Matos', '220123457', '920123456', 'carla.matos@consultoriaporto.pt', 'Responsável Sede Porto');

-- --------------------------------------------------------

--
-- Estrutura da tabela responsavelcargo
--

CREATE TABLE responsavelcargo (
  Responsavel_Estabelecimento_id_estabelecimento_ int(11) NOT NULL,
  Responsavel_id_responsavel_ int(11) NOT NULL,
  Cargo_idCargo_ varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela responsavelcargo
--

INSERT INTO responsavelcargo (Responsavel_Estabelecimento_id_estabelecimento_, Responsavel_id_responsavel_, Cargo_idCargo_) VALUES
(1, 1, '1'),
(2, 2, '2');

-- --------------------------------------------------------

--
-- Estrutura da tabela responsaveltitulo
--

CREATE TABLE responsaveltitulo (
  Responsavel_Estabelecimento_id_estabelecimento_ int(11) NOT NULL,
  Responsavel_id_responsavel_ int(11) NOT NULL,
  Titulo_idTitulo_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela responsaveltitulo
--

INSERT INTO responsaveltitulo (Responsavel_Estabelecimento_id_estabelecimento_, Responsavel_id_responsavel_, Titulo_idTitulo_) VALUES
(1, 1, 3),
(2, 2, 2);

-- --------------------------------------------------------

--
-- Estrutura da tabela titulo
--

CREATE TABLE titulo (
  idTitulo int(11) NOT NULL,
  Nome varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela titulo
--

INSERT INTO titulo (idTitulo, Nome) VALUES
(1, 'Sr.'),
(2, 'Sra.'),
(3, 'Dr.'),
(4, 'Engenheiro'),
(5, 'Mestre');

-- --------------------------------------------------------

--
-- Estrutura da tabela transporte
--

CREATE TABLE transporte (
  MeioDeTransporte_idMeioDeTransporte int(11) NOT NULL,
  Transporte_ID int(11) NOT NULL,
  observacoes text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela transporte
--

INSERT INTO transporte (MeioDeTransporte_idMeioDeTransporte, Transporte_ID, observacoes) VALUES
(1, 1, 'Estação Campo Pequeno (Linha Amarela)'),
(2, 2, 'Paragem Av. República (Linha 728)'),
(3, 3, 'Estação Entrecampos (Linha Sintra)');

-- --------------------------------------------------------

--
-- Estrutura da tabela turma
--

CREATE TABLE turma (
  Curso_codigo varchar(10) NOT NULL,
  Ano_ano int(11) NOT NULL,
  id_turma int(11) NOT NULL,
  sigla varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela turma
--

INSERT INTO turma (Curso_codigo, Ano_ano, id_turma, sigla) VALUES
('EC', 3, 3, 'EC-1'),
('EC', 2, 4, 'EC-15'),
('EI', 1, 1, 'EI-7'),
('EI', 2, 6, 'EI-13'),
('F', 1, 5, 'F-7'),
('MD', 2, 2, 'MD-1');

-- --------------------------------------------------------

--
-- Estrutura da tabela utilizador
--

CREATE TABLE utilizador (
  id_utilizador int(11) NOT NULL,
  nome varchar(50) DEFAULT NULL,
  login varchar(50) DEFAULT NULL,
  password varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela utilizador
--

INSERT INTO utilizador (id_utilizador, nome, login, password) VALUES
(1, 'Ana Silva', 'Silvinha1', 'nyJVawdh7'),
(2, 'Prof. Carlos Braganca', 'formador1', 'pass456'),
(3, 'Maria Antunes', 'administrador1', 'passAdm123'),
(4, 'Joaquina Ferreira', 'JoFerreirinha', 'palavrapasse123'),
(5, 'Aderito Carvalho', 'adminXPTO', 'palavraCHAVE'),
(6, 'David Sousa', 'AmoAMinhaNamorada', 'bolaDEberlim'),
(7, 'Diogo Goncalves', 'SavitarAX', 'kebabEbemBOM'),
(8, 'Afonso da Cota', 'LavaNaPeida', 'souLindo'),
(9, 'Martim Homem', 'AdHominem', 'wAristoteles'),
(10, 'Gustavo Mendes', 'GustavinhoFramaceutico', 'PassDaFarmacia');

-- --------------------------------------------------------

--
-- Estrutura da tabela zona
--

CREATE TABLE zona (
  Localidade_codPostal varchar(10) NOT NULL,
  Zona_ID int(11) NOT NULL,
  designacao varchar(25) DEFAULT NULL,
  mapa varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela zona
--

INSERT INTO zona (Localidade_codPostal, Zona_ID, designacao, mapa) VALUES
('1700-001', 1, 'Centro de Lisboa', 'mapa_centro_lx.png'),
('1700-001', 2, 'Parque das Nações', 'mapa_pn.png'),
('2500-001', 3, 'Centro de Caldas', 'mapa_caldas.png'),
('4000-001', 4, 'Baixa do Porto', 'mapa_porto_baixa,png');

-- --------------------------------------------------------

--
-- Estrutura da tabela zonatransporte
--

CREATE TABLE zonatransporte (
  Zona_Zona_ID_ int(11) NOT NULL,
  Transporte_Transporte_ID_ int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_bin;

--
-- Extraindo dados da tabela zonatransporte
--

INSERT INTO zonatransporte (Zona_Zona_ID_, Transporte_Transporte_ID_) VALUES
(1, 1),
(1, 2),
(1, 3);

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela administrativo
--
ALTER TABLE administrativo
  ADD PRIMARY KEY (id_utilizador),
  ADD KEY FK_Administrativo_Utilizador (Utilizador_id_utilizador);

--
-- Índices para tabela aluno
--
ALTER TABLE aluno
  ADD PRIMARY KEY (id_utilizador),
  ADD UNIQUE KEY numero (numero),
  ADD KEY FK_Aluno_Utilizador (Utilizador_id_utilizador),
  ADD KEY FK_Aluno_noname_Turma (Turma_Curso_codigo,Turma_id_turma),
  ADD KEY FK_Aluno_noname_Curso (Curso_codigo);

--
-- Índices para tabela ano
--
ALTER TABLE ano
  ADD PRIMARY KEY (ano);

--
-- Índices para tabela cargo
--
ALTER TABLE cargo
  ADD PRIMARY KEY (idCargo);

--
-- Índices para tabela curso
--
ALTER TABLE curso
  ADD PRIMARY KEY (codigo);

--
-- Índices para tabela disciplina
--
ALTER TABLE disciplina
  ADD PRIMARY KEY (idDisciplina);

--
-- Índices para tabela disponibilidade
--
ALTER TABLE disponibilidade
  ADD PRIMARY KEY (Empresa_nrContribuinte_,Ano_ano_),
  ADD KEY FK_Ano_Disponibilidade_Empresa_ (Ano_ano_);

--
-- Índices para tabela empresa
--
ALTER TABLE empresa
  ADD PRIMARY KEY (nrContribuinte),
  ADD UNIQUE KEY nrContribuinte (nrContribuinte);

--
-- Índices para tabela empresalocalidade
--
ALTER TABLE empresalocalidade
  ADD PRIMARY KEY (Empresa_nrContribuinte_,Localidade_codPostal_),
  ADD KEY FK_Localidade_EmpresaLocalidade_Empresa_ (Localidade_codPostal_);

--
-- Índices para tabela empresa_ramodeatividade
--
ALTER TABLE empresa_ramodeatividade
  ADD PRIMARY KEY (Empresa_nrContribuinte_,ramoDeAtividade_codigoCAE_),
  ADD KEY FK_ramoDeAtividade_Empresa_ramoDeAtividade_Empresa_ (ramoDeAtividade_codigoCAE_);

--
-- Índices para tabela estabelecimento
--
ALTER TABLE estabelecimento
  ADD PRIMARY KEY (id_estabelecimento),
  ADD KEY FK_Estabelecimento_noname_Empresa (Empresa_nrContribuinte),
  ADD KEY FK_Estabelecimento_noname_Localidade (Localidade_codPostal);

--
-- Índices para tabela estabelecimentohorario
--
ALTER TABLE estabelecimentohorario
  ADD PRIMARY KEY (Estabelecimento_id_estabelecimento_,HorarioFuncionamento_HorarioFuncionamento_ID_),
  ADD KEY FK_HorarioFuncionamento_EstabelecimentoHorario_Estabelecimento_ (HorarioFuncionamento_HorarioFuncionamento_ID_);

--
-- Índices para tabela estabelecimentoproduto
--
ALTER TABLE estabelecimentoproduto
  ADD PRIMARY KEY (Estabelecimento_id_estabelecimento_,Produto_id_produto_),
  ADD KEY FK_Produto_EstabelecimentoProduto_Estabelecimento_ (Produto_id_produto_);

--
-- Índices para tabela estagio
--
ALTER TABLE estagio
  ADD PRIMARY KEY (id_estagio),
  ADD KEY FK_Estagio_noname_Estabelecimento (Estabelecimento_id_estabelecimento);

--
-- Índices para tabela estagioaluno
--
ALTER TABLE estagioaluno
  ADD PRIMARY KEY (Aluno_id_utilizador_,Estagio_id_estagio_),
  ADD KEY FK_Estagio_EstagioAluno_Aluno_ (Estagio_id_estagio_);

--
-- Índices para tabela formador
--
ALTER TABLE formador
  ADD PRIMARY KEY (id_utilizador),
  ADD UNIQUE KEY numero (numero),
  ADD KEY FK_Formador_Utilizador (Utilizador_id_utilizador),
  ADD KEY FK_Formador_noname_Estagio (Estagio_id_estagio);

--
-- Índices para tabela formadordisciplina
--
ALTER TABLE formadordisciplina
  ADD PRIMARY KEY (Formador_id_utilizador_,Disciplina_idDisciplina_),
  ADD KEY FK_Disciplina_FormadorDisciplina_Formador_ (Disciplina_idDisciplina_);

--
-- Índices para tabela horariofuncionamento
--
ALTER TABLE horariofuncionamento
  ADD PRIMARY KEY (HorarioFuncionamento_ID);

--
-- Índices para tabela linha
--
ALTER TABLE linha
  ADD PRIMARY KEY (idLinha);

--
-- Índices para tabela localidade
--
ALTER TABLE localidade
  ADD PRIMARY KEY (codPostal);

--
-- Índices para tabela mediaestabelecimento
--
ALTER TABLE mediaestabelecimento
  ADD PRIMARY KEY (Estabelecimento_id_estabelecimento_,Ano_ano_),
  ADD KEY FK_Ano_MediaEstabelecimento_Estabelecimento_ (Ano_ano_);

--
-- Índices para tabela meiodetransporte
--
ALTER TABLE meiodetransporte
  ADD PRIMARY KEY (idMeioDeTransporte);

--
-- Índices para tabela meiodetransportelinha
--
ALTER TABLE meiodetransportelinha
  ADD PRIMARY KEY (Linha_idLinha_,MeioDeTransporte_idMeioDeTransporte_),
  ADD KEY FK_MeioDeTransporte_MeioDeTransporteLinha_Linha_ (MeioDeTransporte_idMeioDeTransporte_);

--
-- Índices para tabela produto
--
ALTER TABLE produto
  ADD PRIMARY KEY (id_produto);

--
-- Índices para tabela ramodeatividade
--
ALTER TABLE ramodeatividade
  ADD PRIMARY KEY (codigoCAE);

--
-- Índices para tabela responsavel
--
ALTER TABLE responsavel
  ADD PRIMARY KEY (Estabelecimento_id_estabelecimento,id_responsavel),
  ADD KEY FK_Responsavel_noname_Estagio (Estagio_id_estagio);

--
-- Índices para tabela responsavelcargo
--
ALTER TABLE responsavelcargo
  ADD PRIMARY KEY (Responsavel_Estabelecimento_id_estabelecimento_,Responsavel_id_responsavel_,Cargo_idCargo_),
  ADD KEY FK_Cargo_ResponsavelCargo_Responsavel_ (Cargo_idCargo_);

--
-- Índices para tabela responsaveltitulo
--
ALTER TABLE responsaveltitulo
  ADD PRIMARY KEY (Responsavel_Estabelecimento_id_estabelecimento_,Responsavel_id_responsavel_,Titulo_idTitulo_),
  ADD KEY FK_Titulo_ResponsavelTitulo_Responsavel_ (Titulo_idTitulo_);

--
-- Índices para tabela titulo
--
ALTER TABLE titulo
  ADD PRIMARY KEY (idTitulo);

--
-- Índices para tabela transporte
--
ALTER TABLE transporte
  ADD PRIMARY KEY (Transporte_ID),
  ADD KEY FK_Transporte_noname_MeioDeTransporte (MeioDeTransporte_idMeioDeTransporte);

--
-- Índices para tabela turma
--
ALTER TABLE turma
  ADD PRIMARY KEY (Curso_codigo,id_turma),
  ADD KEY FK_Turma_noname_Ano (Ano_ano);

--
-- Índices para tabela utilizador
--
ALTER TABLE utilizador
  ADD PRIMARY KEY (id_utilizador),
  ADD UNIQUE KEY login (login);

--
-- Índices para tabela zona
--
ALTER TABLE zona
  ADD PRIMARY KEY (Zona_ID),
  ADD KEY FK_Zona_noname_Localidade (Localidade_codPostal);

--
-- Índices para tabela zonatransporte
--
ALTER TABLE zonatransporte
  ADD PRIMARY KEY (Zona_Zona_ID_,Transporte_Transporte_ID_),
  ADD KEY FK_Transporte_ZonaTransporte_Zona_ (Transporte_Transporte_ID_);

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela administrativo
--
ALTER TABLE administrativo
  ADD CONSTRAINT FK_Administrativo_Utilizador FOREIGN KEY (Utilizador_id_utilizador) REFERENCES utilizador (id_utilizador) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela aluno
--
ALTER TABLE aluno
  ADD CONSTRAINT FK_Aluno_Utilizador FOREIGN KEY (Utilizador_id_utilizador) REFERENCES utilizador (id_utilizador) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Aluno_noname_Curso FOREIGN KEY (Curso_codigo) REFERENCES curso (codigo) ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Aluno_noname_Turma FOREIGN KEY (Turma_Curso_codigo,Turma_id_turma) REFERENCES turma (Curso_codigo, id_turma) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Limitadores para a tabela disponibilidade
--
ALTER TABLE disponibilidade
  ADD CONSTRAINT FK_Ano_Disponibilidade_Empresa_ FOREIGN KEY (Ano_ano_) REFERENCES ano (ano) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Empresa_Disponibilidade_Ano_ FOREIGN KEY (Empresa_nrContribuinte_) REFERENCES empresa (nrContribuinte) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela empresalocalidade
--
ALTER TABLE empresalocalidade
  ADD CONSTRAINT FK_Empresa_EmpresaLocalidade_Localidade_ FOREIGN KEY (Empresa_nrContribuinte_) REFERENCES empresa (nrContribuinte) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Localidade_EmpresaLocalidade_Empresa_ FOREIGN KEY (Localidade_codPostal_) REFERENCES localidade (codPostal) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela empresa_ramodeatividade
--
ALTER TABLE empresa_ramodeatividade
  ADD CONSTRAINT FK_Empresa_Empresa_ramoDeAtividade_ramoDeAtividade_ FOREIGN KEY (Empresa_nrContribuinte_) REFERENCES empresa (nrContribuinte) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_ramoDeAtividade_Empresa_ramoDeAtividade_Empresa_ FOREIGN KEY (ramoDeAtividade_codigoCAE_) REFERENCES ramodeatividade (codigoCAE) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela estabelecimento
--
ALTER TABLE estabelecimento
  ADD CONSTRAINT FK_Estabelecimento_noname_Empresa FOREIGN KEY (Empresa_nrContribuinte) REFERENCES empresa (nrContribuinte) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Estabelecimento_noname_Localidade FOREIGN KEY (Localidade_codPostal) REFERENCES localidade (codPostal) ON UPDATE CASCADE;

--
-- Limitadores para a tabela estabelecimentohorario
--
ALTER TABLE estabelecimentohorario
  ADD CONSTRAINT FK_Estabelecimento_EstabelecimentoHorario_HorarioFuncionamento_ FOREIGN KEY (Estabelecimento_id_estabelecimento_) REFERENCES estabelecimento (id_estabelecimento) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_HorarioFuncionamento_EstabelecimentoHorario_Estabelecimento_ FOREIGN KEY (HorarioFuncionamento_HorarioFuncionamento_ID_) REFERENCES horariofuncionamento (HorarioFuncionamento_ID) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela estabelecimentoproduto
--
ALTER TABLE estabelecimentoproduto
  ADD CONSTRAINT FK_Estabelecimento_EstabelecimentoProduto_Produto_ FOREIGN KEY (Estabelecimento_id_estabelecimento_) REFERENCES estabelecimento (id_estabelecimento) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Produto_EstabelecimentoProduto_Estabelecimento_ FOREIGN KEY (Produto_id_produto_) REFERENCES produto (id_produto) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela estagio
--
ALTER TABLE estagio
  ADD CONSTRAINT FK_Estagio_noname_Estabelecimento FOREIGN KEY (Estabelecimento_id_estabelecimento) REFERENCES estabelecimento (id_estabelecimento) ON UPDATE CASCADE;

--
-- Limitadores para a tabela estagioaluno
--
ALTER TABLE estagioaluno
  ADD CONSTRAINT FK_Aluno_EstagioAluno_Estagio_ FOREIGN KEY (Aluno_id_utilizador_) REFERENCES aluno (id_utilizador) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Estagio_EstagioAluno_Aluno_ FOREIGN KEY (Estagio_id_estagio_) REFERENCES estagio (id_estagio) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela formador
--
ALTER TABLE formador
  ADD CONSTRAINT FK_Formador_Utilizador FOREIGN KEY (Utilizador_id_utilizador) REFERENCES utilizador (id_utilizador) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Formador_noname_Estagio FOREIGN KEY (Estagio_id_estagio) REFERENCES estagio (id_estagio) ON UPDATE CASCADE;

--
-- Limitadores para a tabela formadordisciplina
--
ALTER TABLE formadordisciplina
  ADD CONSTRAINT FK_Disciplina_FormadorDisciplina_Formador_ FOREIGN KEY (Disciplina_idDisciplina_) REFERENCES disciplina (idDisciplina) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Formador_FormadorDisciplina_Disciplina_ FOREIGN KEY (Formador_id_utilizador_) REFERENCES formador (id_utilizador) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela mediaestabelecimento
--
ALTER TABLE mediaestabelecimento
  ADD CONSTRAINT FK_Ano_MediaEstabelecimento_Estabelecimento_ FOREIGN KEY (Ano_ano_) REFERENCES ano (ano) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Estabelecimento_MediaEstabelecimento_Ano_ FOREIGN KEY (Estabelecimento_id_estabelecimento_) REFERENCES estabelecimento (id_estabelecimento) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela meiodetransportelinha
--
ALTER TABLE meiodetransportelinha
  ADD CONSTRAINT FK_Linha_MeioDeTransporteLinha_MeioDeTransporte_ FOREIGN KEY (Linha_idLinha_) REFERENCES linha (idLinha) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_MeioDeTransporte_MeioDeTransporteLinha_Linha_ FOREIGN KEY (MeioDeTransporte_idMeioDeTransporte_) REFERENCES meiodetransporte (idMeioDeTransporte) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela responsavel
--
ALTER TABLE responsavel
  ADD CONSTRAINT FK_Responsavel_noname_Estabelecimento FOREIGN KEY (Estabelecimento_id_estabelecimento) REFERENCES estabelecimento (id_estabelecimento) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Responsavel_noname_Estagio FOREIGN KEY (Estagio_id_estagio) REFERENCES estagio (id_estagio) ON UPDATE CASCADE;

--
-- Limitadores para a tabela responsavelcargo
--
ALTER TABLE responsavelcargo
  ADD CONSTRAINT FK_Cargo_ResponsavelCargo_Responsavel_ FOREIGN KEY (Cargo_idCargo_) REFERENCES cargo (idCargo) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Responsavel_ResponsavelCargo_Cargo_ FOREIGN KEY (Responsavel_Estabelecimento_id_estabelecimento_,Responsavel_id_responsavel_) REFERENCES responsavel (Estabelecimento_id_estabelecimento, id_responsavel) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela responsaveltitulo
--
ALTER TABLE responsaveltitulo
  ADD CONSTRAINT FK_Responsavel_ResponsavelTitulo_Titulo_ FOREIGN KEY (Responsavel_Estabelecimento_id_estabelecimento_,Responsavel_id_responsavel_) REFERENCES responsavel (Estabelecimento_id_estabelecimento, id_responsavel) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Titulo_ResponsavelTitulo_Responsavel_ FOREIGN KEY (Titulo_idTitulo_) REFERENCES titulo (idTitulo) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela transporte
--
ALTER TABLE transporte
  ADD CONSTRAINT FK_Transporte_noname_MeioDeTransporte FOREIGN KEY (MeioDeTransporte_idMeioDeTransporte) REFERENCES meiodetransporte (idMeioDeTransporte) ON UPDATE CASCADE;

--
-- Limitadores para a tabela turma
--
ALTER TABLE turma
  ADD CONSTRAINT FK_Turma_noname_Ano FOREIGN KEY (Ano_ano) REFERENCES ano (ano) ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Turma_noname_Curso FOREIGN KEY (Curso_codigo) REFERENCES curso (codigo) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limitadores para a tabela zona
--
ALTER TABLE zona
  ADD CONSTRAINT FK_Zona_noname_Localidade FOREIGN KEY (Localidade_codPostal) REFERENCES localidade (codPostal) ON UPDATE CASCADE;

--
-- Limitadores para a tabela zonatransporte
--
ALTER TABLE zonatransporte
  ADD CONSTRAINT FK_Transporte_ZonaTransporte_Zona_ FOREIGN KEY (Transporte_Transporte_ID_) REFERENCES transporte (Transporte_ID) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT FK_Zona_ZonaTransporte_Transporte_ FOREIGN KEY (Zona_Zona_ID_) REFERENCES zona (Zona_ID) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
