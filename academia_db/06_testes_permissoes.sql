-- 06_testes_permissoes.sql
-- Execute os blocos em conexoes separadas do Workbench usando cada conta.
-- Perfil academia_consulta: esperado - SELECT permitido; INSERT negado (1142).
SELECT id_aluno, nome FROM academia_db.aluno ORDER BY id_aluno LIMIT 3;
INSERT INTO academia_db.aluno
  (nome, cpf, email, data_nascimento, data_cadastro, status_aluno)
VALUES
  ('Teste bloqueado consulta', '99999999991', 'teste.consulta@example.test',
   '2000-01-01', CURRENT_DATE, 'Ativo');

-- Perfil academia_atendente: esperado - INSERT permitido; DELETE negado (1142).
-- O ROLLBACK evita deixar o registro de teste na base.
START TRANSACTION;
INSERT INTO academia_db.aluno
  (nome, cpf, email, data_nascimento, data_cadastro, status_aluno)
VALUES
  ('Teste transacao atendente', '99999999992', 'teste.atendente@example.test',
   '2000-01-01', CURRENT_DATE, 'Ativo');
SELECT CURRENT_USER() AS perfil, ROW_COUNT() AS linhas_inseridas;
ROLLBACK;
-- id inexistente torna a tentativa inofensiva; o servidor deve barrar pelo privilegio.
DELETE FROM academia_db.aluno WHERE id_aluno = 4294967295;

