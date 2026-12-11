-- TP2 - testes que devem ser rejeitados pelo SGBD.
-- Execute as instrucoes uma por vez, depois dos scripts 01 e 02.
USE academia_db;

-- Deve falhar por FK: nao existe aluno com id_aluno = 999999.
INSERT INTO ficha_saude (id_aluno, altura_m, peso_kg, data_atualizacao)
VALUES (999999, 1.70, 70.00, CURRENT_DATE);

-- Deve falhar por CHECK (execute separadamente): duracao precisa ser maior que zero.
INSERT INTO plano (nome, duracao_meses, valor_mensal, descricao)
VALUES ('Plano invalido teste', 0, 10.00, 'Registro que deve ser rejeitado');
