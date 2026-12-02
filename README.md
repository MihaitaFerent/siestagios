# SIEstágios — Sistema de Gestão de Estágios

Projeto da unidade curricular de **Bases de Dados** (Licenciatura em Engenharia Informática, ISCTE, 2025/2026), desenvolvido em grupo em duas entregas.

O sistema apoia a gestão de estágios curriculares numa escola profissional: alunos, formadores, pessoal administrativo, empresas, estabelecimentos, responsáveis, transportes, zonas e a avaliação final de cada estágio.

## Estrutura do repositório

```
.
├── enunciados/                 Enunciados oficiais das Partes 1 e 2 (PDF)
├── parte1-modelacao/           Parte 1 — conceção da base de dados
│   ├── relatorio/              Relatório P-P1 (diagrama de classes, esquema relacional,
│   │                           dicionário de dados, integridade referencial)
│   ├── boUML/                  Projeto BoUML com o diagrama de classes
│   ├── SIESTAGIOS60.xmi        Export XMI do diagrama
│   └── sql/
│       ├── SIESTAGIOS60_ddl.sql        SQL-DDL gerado com o UmlToRel
│       └── siestagios-60_backup.sql    Backup MariaDB (estrutura + dados de teste)
└── parte2-automatismos/        Parte 2 — automatismos, consultas e protótipo web
    ├── relatorio/              Relatório P-P2
    ├── sql/
    │   ├── bd2526_v2_base_docentes.sql Base fornecida pelos docentes (modelo relacional de partida)
    │   ├── bd2526.sql                  Backup final: dados + triggers, procedures, funções e views
    │   └── pesquisa_de_dados.sql       Consultas Q1–Q6 e views V1–V2
    └── prototipo_web/          Protótipo em PHP + MySQLi
```

## Parte 1 — Modelação

- **Diagrama de classes** em BoUML (`parte1-modelacao/boUML`), exportado para XMI.
- **Modelo relacional** com 33 tabelas, obtido com o UmlToRel; classes auxiliares (`Titulo`, `Cargo`, `Ano`, `Localidade`, `Zona`, `MeioDeTransporte`, `Linha`, …) uniformizam os dados em vez de texto livre.
- Dicionário de dados, estratégia de integridade referencial (`ON DELETE` / `ON UPDATE`) e restrição de multiplicidade (uma turma tem entre 10 e 28 alunos) descritos no relatório.
- Base de dados implementada em **MariaDB** com dados de teste em todas as tabelas.

## Parte 2 — Automatismos, consultas e protótipo

Nesta parte seguiu-se o modelo relacional disponibilizado pelos docentes (`bd2526`, 20 tabelas).

| Tipo | Nome | O que faz |
|---|---|---|
| Trigger | `T1.INSERT` / `T1.UPDATE` | Valida que a classificação do estágio está entre 1 e 5 |
| Trigger | `T2.UPDATE` | Impede data de início posterior à data de fim |
| Procedure | `P1(aluno, estabelecimento, formador, estabelecimento_empresa)` | Regista um estágio depois de validar que as entidades existem |
| Procedure | `P2(dias)` | Lista os estágios que começam dentro de N dias |
| Função | `F1(empresa, estabelecimento, ano)` | Devolve a média de classificação de um estabelecimento num ano letivo |
| Função | `F2(…, pesos)` | Calcula a nota final com pesos configuráveis (empresa, escola, relatório, procura) |
| Views | `V1`, `V2` | Desempenho por formador; média das notas finais por empresa e curso |

As consultas Q1–Q6 (agregações com `GROUP BY` / `HAVING` e subconsultas) estão em `sql/pesquisa_de_dados.sql`.

## Como correr

Requisitos: MariaDB/MySQL e PHP (por exemplo, XAMPP).

**Base de dados (Parte 2)**

1. Criar a base de dados `bd2526`.
2. Importar `parte2-automatismos/sql/bd2526.sql` (phpMyAdmin ou `mysql bd2526 < bd2526.sql`).

**Protótipo web**

1. Copiar `parte2-automatismos/prototipo_web/` para a pasta do servidor (`htdocs` no XAMPP).
2. Confirmar as credenciais em `db.php` (por defeito: `root`, sem password, base `bd2526`).
3. Abrir `http://localhost/prototipo_web/`.

O protótipo tem três perfis:

- **Administrador** — registar, editar e apagar estágios; adicionar alunos.
- **Aluno** — consultar a lista de empresas e respetivos estabelecimentos.
- **Formador** — registar/editar as notas dos estágios.

**Parte 1:** `parte1-modelacao/sql/siestagios-60_backup.sql` recria o esquema e os dados de teste.

## Notas

- Projeto académico: o protótipo não tem autenticação real, guarda passwords em texto simples e constrói as queries SQL por concatenação (vulnerável a SQL injection). Serve para demonstrar a base de dados, não para uso em produção.
- Em `pesquisa_de_dados.sql`, a view `V2` tem um erro de escrita (`frima` em vez de `firma`); a versão correta está nas views do backup `bd2526.sql`.
- Os dados nos ficheiros SQL são todos de teste.

## Autores

Adrien Maxinese, Afonso da Cota Bonito e Mihaita Danut Ferent.

Docentes: Bráulio Alexandre Barreira Alturas e José Rafael Moita Coelho.
