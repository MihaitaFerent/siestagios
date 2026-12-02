/*  ======================================================================
    BASE DE DADOS - SIESTÁGIOS (Parte 2)
   
    Mihaita Danut Ferent - nº 130505
    Afonso da Cota Bonito- nº 129835
    Adrien Maxinese - nº 129877
   
    Ano Letivo: 2024/2025
======================================================================= */

-- =======================================================================
--  PARTE 2: PESQUISA DE DADOS
-- =======================================================================

/*  Q1. Apresente o nome do formador e o número total de estágios que 
        supervisionou, apenas para formadores com mais de 1 estágio.    */

SELECT nome, COUNT(*) FROM estagio, utilizador WHERE formador_id = utilizador_id GROUP BY formador_id HAVING COUNT(*) > 1;

--------------------------------------------------------------------------

/*  Q2. Apresente o nome da empresa e a média das notas atribuídas aos
        alunos (pela empresa), apenas para empresas com média igual ou 
        superior a 14.                                                  */

SELECT firma, AVG(nota_empresa) FROM empresa, estagio WHERE empresa_id = estabelecimento_empresa_id GROUP BY empresa_id HAVING AVG(nota_empresa) >= 14;

--------------------------------------------------------------------------

/*  Q3. Apresente o nome da empresa e o total de produtos comercializados,
        para empresas que comercializem pelo menos 1 produto.           */

SELECT firma, COUNT(*) FROM empresa, comercializa WHERE empresa_id = estabelecimento_empresa_id GROUP BY empresa_id HAVING COUNT(*) >= 1;

/*  Q4. Apresente o nome da empresa e o número total de estágios, apenas 
        para empresas com pelo menos 1 estágio.                         */

SELECT firma, COUNT(*) FROM empresa, estagio WHERE empresa_id = estabelecimento_empresa_id GROUP BY empresa_id HAVING COUNT(*) >= 1;

/*  Q5. Apresente o nome dos cursos que têm um número de turmas superior à
    média geral de turmas por curso.                                    */

SELECT designacao, COUNT(*) From curso, turma WHERE curso.curso_id = turma.curso_id GROUP BY curso.curso_id HAVING COUNT(*) > ( (SELECT COUNT(*) FROM turma) / (SELECT COUNT(*) FROM curso) );

/*  Q6. Apresente o nome dos formadores, a média das notas dos estágios 
    (final) que orientaram e a média global de todas as notas de estágio 
    (final), apenas para os formadores cuja média individual de notas seja
    superior à média global das notas de estágio (final).               */

SELECT nome, AVG(nota_final), (SELECT AVG(nota_final) FROM estagio) FROM utilizador, estagio WHERE utilizador_id = formador_id GROUP BY formador_id HAVING AVG(nota_final) > (SELECT AVG(nota_final) FROM estagio);

/*  V1. Crie uma view que apresente os detalhes dos estágios orientados
        pelos formadores, apresentado o nome do formador, o número de 
        estágios que orientou, a média das notas finais desses estágios e 
        a média geral de todas as notas finais de estágio.               */

CREATE VIEW V1 AS SELECT nome, COUNT(*), AVG(nota_final), (SELECT AVG(nota_final) FROM estagio) FROM utilizador, estagio WHERE utilizador_id = formador_id GROUP BY formador_id;

/*  V2. Crie uma view que mostre a média das notas fiais de estágio de
        cada empresa, agrupadas por empresa e curso.                     */

CREATE VIEW V2 AS SELECT firma, designacao, AVG(nota_final) FROM empresa, curso, estagio, aluno, turma
WHERE empresa_id = estabelecimento_empresa_id AND estagio.aluno_id = aluno.utilizador_id AND aluno.turma_id = turma.turma_id AND turma.curso_id = curso.curso_id
GROUP BY empresa_id, curso.curso_id;
