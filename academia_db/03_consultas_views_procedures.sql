-- TP2 - Etapas 5, 6 e 7 (DQL, views e stored procedures)
USE academia_db;

-- Consulta 1: quais alunos estao ativos? WHERE e ORDER BY.
SELECT id_aluno, nome, telefone
FROM aluno
WHERE status_aluno = 'Ativo'
ORDER BY nome ASC;

-- Consulta 2: qual plano cada aluno contratou? INNER JOIN entre matricula e aluno.
SELECT m.id_matricula, a.nome AS aluno, p.nome AS plano, m.data_inicio, m.status_matricula
FROM matricula AS m
INNER JOIN aluno AS a ON a.id_aluno = m.id_aluno
INNER JOIN plano AS p ON p.id_plano = m.id_plano
ORDER BY a.nome;

-- Consulta 3: quais alunos estao inscritos em cada aula? Inclui a associativa e as entidades relacionadas.
SELECT a.nome AS aluno, mo.nome AS modalidade, au.dia_semana, au.horario, aa.data_inscricao, aa.presenca
FROM aluno_aula AS aa
INNER JOIN aluno AS a ON a.id_aluno = aa.id_aluno
INNER JOIN aula AS au ON au.id_aula = aa.id_aula
INNER JOIN modalidade AS mo ON mo.id_modalidade = au.id_modalidade
ORDER BY mo.nome, au.dia_semana, a.nome;

-- Consulta 4: todas as aulas, inclusive a aula sem inscricoes (LEFT JOIN).
SELECT au.id_aula, mo.nome AS modalidade, au.dia_semana, au.horario, a.nome AS aluno
FROM aula AS au
INNER JOIN modalidade AS mo ON mo.id_modalidade = au.id_modalidade
LEFT JOIN aluno_aula AS aa ON aa.id_aula = au.id_aula
LEFT JOIN aluno AS a ON a.id_aluno = aa.id_aluno
ORDER BY au.id_aula, a.nome;

-- Consulta 5: quantas inscricoes existem em cada modalidade? COUNT e GROUP BY.
SELECT mo.nome AS modalidade, COUNT(aa.id_aluno) AS total_inscricoes
FROM modalidade AS mo
LEFT JOIN aula AS au ON au.id_modalidade = mo.id_modalidade
LEFT JOIN aluno_aula AS aa ON aa.id_aula = au.id_aula
GROUP BY mo.id_modalidade, mo.nome
ORDER BY total_inscricoes DESC, mo.nome;

-- View de detalhamento: matriculas com nome de aluno e plano.
CREATE OR REPLACE VIEW vw_detalhamento_matriculas AS
SELECT m.id_matricula, a.id_aluno, a.nome AS aluno, p.nome AS plano,
       p.valor_mensal, m.data_inicio, m.data_fim, m.status_matricula, m.forma_pagamento
FROM matricula AS m
INNER JOIN aluno AS a ON a.id_aluno = m.id_aluno
INNER JOIN plano AS p ON p.id_plano = m.id_plano;

-- Consultas da view; a segunda demonstra filtro WHERE.
SELECT * FROM vw_detalhamento_matriculas ORDER BY id_matricula;
SELECT * FROM vw_detalhamento_matriculas WHERE status_matricula = 'Ativa' ORDER BY aluno;

-- View de resumo: quantidade de matriculas totais e ativas por plano (agregacao + GROUP BY).
CREATE OR REPLACE VIEW vw_resumo_planos AS
SELECT p.id_plano, p.nome AS plano,
       COUNT(m.id_matricula) AS quantidade_matriculas,
       SUM(CASE WHEN m.status_matricula = 'Ativa' THEN 1 ELSE 0 END) AS matriculas_ativas
FROM plano AS p
LEFT JOIN matricula AS m ON m.id_plano = p.id_plano
GROUP BY p.id_plano, p.nome;

-- Consulta da view e filtro WHERE na view.
SELECT * FROM vw_resumo_planos ORDER BY plano;
SELECT * FROM vw_resumo_planos WHERE matriculas_ativas > 0 ORDER BY plano;

-- Procedures: executar cada CALL com dois valores de entrada.
DROP PROCEDURE IF EXISTS sp_listar_aulas_aluno;
DROP PROCEDURE IF EXISTS sp_contar_matriculas_ativas;
DELIMITER //
CREATE PROCEDURE sp_listar_aulas_aluno(IN p_id_aluno INT UNSIGNED)
BEGIN
  SELECT a.nome AS aluno, mo.nome AS modalidade, au.dia_semana, au.horario,
         aa.data_inscricao, aa.presenca
  FROM aluno_aula AS aa
  INNER JOIN aluno AS a ON a.id_aluno = aa.id_aluno
  INNER JOIN aula AS au ON au.id_aula = aa.id_aula
  INNER JOIN modalidade AS mo ON mo.id_modalidade = au.id_modalidade
  WHERE aa.id_aluno = p_id_aluno
  ORDER BY au.dia_semana, au.horario;
END//

CREATE PROCEDURE sp_contar_matriculas_ativas(IN p_id_aluno INT UNSIGNED, OUT p_total INT)
BEGIN
  SELECT COUNT(*) INTO p_total
  FROM matricula
  WHERE id_aluno = p_id_aluno AND status_matricula = 'Ativa';
END//
DELIMITER ;

-- Procedure parametrizada: aluno 1 tem inscricoes; aluno 4 nao tem inscricoes em aula.
CALL sp_listar_aulas_aluno(1);
CALL sp_listar_aulas_aluno(4);

-- Procedure com OUT: testar aluno 1 (1 matricula ativa) e aluno 3 (0).
CALL sp_contar_matriculas_ativas(1, @total_ativas_aluno_1);
SELECT @total_ativas_aluno_1 AS matriculas_ativas_aluno_1;
CALL sp_contar_matriculas_ativas(3, @total_ativas_aluno_3);
SELECT @total_ativas_aluno_3 AS matriculas_ativas_aluno_3;
