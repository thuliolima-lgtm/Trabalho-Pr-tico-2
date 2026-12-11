-- TP2 - Etapa 3 (DML)
-- Executar depois de 01_estrutura.sql. Registros inteiramente ficticios.
USE academia_db;

INSERT INTO aluno (id_aluno, nome, cpf, telefone, email, data_nascimento, data_cadastro, status_aluno) VALUES
(1, 'Ana Souza',     '11111111111', '35999111111', 'ana.souza@example.test',     '2002-04-10', '2026-01-10', 'Ativo'),
(2, 'Bruno Lima',    '22222222222', '35999222222', 'bruno.lima@example.test',    '1998-08-21', '2026-02-05', 'Ativo'),
(3, 'Carla Mendes',  '33333333333', '35999333333', 'carla.mendes@example.test',  '2001-11-15', '2026-03-12', 'Ativo'),
(4, 'Diego Alves',   '44444444444', '35999444444', 'diego.alves@example.test',   '1995-02-03', '2026-04-01', 'Inativo'),
(5, 'Eduarda Reis',  '55555555555', '35999555555', 'eduarda.reis@example.test',  '2003-06-19', '2026-05-20', 'Ativo'),
(6, 'Felipe Costa',  '66666666666', '35999666666', 'felipe.costa@example.test',  '1999-09-09', '2026-06-15', 'Ativo'),
(7, 'Aluno de teste para exclusao', '77777777777', NULL, 'aluno.excluir@example.test', '2000-01-01', '2026-07-01', 'Inativo')
ON DUPLICATE KEY UPDATE nome = VALUES(nome), telefone = VALUES(telefone), email = VALUES(email), status_aluno = VALUES(status_aluno);

INSERT INTO ficha_saude (id_aluno, altura_m, peso_kg, observacoes, data_atualizacao) VALUES
(1, 1.65, 62.50, 'Registro ficticio para demonstracao.', '2026-11-01'),
(2, 1.78, 80.00, 'Registro ficticio para demonstracao.', '2026-11-02'),
(3, 1.60, 58.00, 'Registro ficticio para demonstracao.', '2026-11-03'),
(4, 1.82, 91.00, 'Registro ficticio para demonstracao.', '2026-11-04'),
(5, 1.70, 65.00, 'Registro ficticio para demonstracao.', '2026-11-05'),
(6, 1.75, 74.00, 'Registro ficticio para demonstracao.', '2026-11-06')
ON DUPLICATE KEY UPDATE altura_m = VALUES(altura_m), peso_kg = VALUES(peso_kg), data_atualizacao = VALUES(data_atualizacao);

INSERT INTO plano (id_plano, nome, duracao_meses, valor_mensal, descricao) VALUES
(1, 'Mensal', 1, 100.00, 'Plano com cobranca mensal.'),
(2, 'Trimestral', 3, 90.00, 'Valor mensal para contrato trimestral.'),
(3, 'Anual', 12, 75.00, 'Valor mensal para contrato anual.')
ON DUPLICATE KEY UPDATE duracao_meses = VALUES(duracao_meses), valor_mensal = VALUES(valor_mensal), descricao = VALUES(descricao);

INSERT INTO matricula (id_matricula, id_aluno, id_plano, data_inicio, data_fim, status_matricula, forma_pagamento) VALUES
(1, 1, 3, '2026-01-10', NULL, 'Ativa', 'Pix'),
(2, 2, 2, '2026-02-05', NULL, 'Ativa', 'Cartao'),
(3, 3, 1, '2026-03-12', '2026-04-12', 'Encerrada', 'Dinheiro'),
(4, 4, 1, '2026-04-01', '2026-05-01', 'Cancelada', 'Boleto'),
(5, 5, 3, '2026-05-20', NULL, 'Ativa', 'Pix'),
(6, 6, 2, '2026-06-15', NULL, 'Ativa', 'Cartao')
ON DUPLICATE KEY UPDATE id_plano = VALUES(id_plano), data_inicio = VALUES(data_inicio), data_fim = VALUES(data_fim), status_matricula = VALUES(status_matricula), forma_pagamento = VALUES(forma_pagamento);

INSERT INTO instrutor (id_instrutor, nome, cref, telefone, email, especialidade) VALUES
(1, 'Marcos Oliveira', 'CREF-001', '35988111111', 'marcos@example.test', 'Musculacao'),
(2, 'Juliana Ferreira', 'CREF-002', '35988222222', 'juliana@example.test', 'Danca e Pilates'),
(3, 'Rafael Santos', 'CREF-003', '35988333333', 'rafael@example.test', 'Condicionamento fisico')
ON DUPLICATE KEY UPDATE nome = VALUES(nome), telefone = VALUES(telefone), email = VALUES(email), especialidade = VALUES(especialidade);

INSERT INTO modalidade (id_modalidade, nome, descricao) VALUES
(1, 'Musculacao', 'Treinamento com pesos e aparelhos.'),
(2, 'Spinning', 'Ciclismo indoor.'),
(3, 'Danca', 'Aulas coletivas de danca.'),
(4, 'Pilates', 'Exercicios de postura e flexibilidade.')
ON DUPLICATE KEY UPDATE descricao = VALUES(descricao);

INSERT INTO aula (id_aula, id_modalidade, id_instrutor, dia_semana, horario, capacidade) VALUES
(1, 1, 1, 'Segunda', '08:00:00', 20),
(2, 1, 1, 'Quarta',  '18:00:00', 20),
(3, 2, 3, 'Terca',   '07:00:00', 15),
(4, 3, 2, 'Quinta',  '19:00:00', 18),
(5, 4, 2, 'Sabado',  '09:00:00', 12),
(6, 4, 2, 'Domingo', '10:00:00', 10)
ON DUPLICATE KEY UPDATE id_instrutor = VALUES(id_instrutor), horario = VALUES(horario), capacidade = VALUES(capacidade);

INSERT INTO aluno_aula (id_aluno, id_aula, data_inscricao, presenca) VALUES
(1, 1, '2026-11-01', TRUE),
(1, 3, '2026-11-02', TRUE),
(2, 1, '2026-11-01', FALSE),
(2, 4, '2026-11-03', TRUE),
(3, 2, '2026-11-04', TRUE),
(5, 3, '2026-11-05', FALSE),
(6, 5, '2026-11-06', TRUE)
ON DUPLICATE KEY UPDATE data_inscricao = VALUES(data_inscricao), presenca = VALUES(presenca);

-- UPDATE: alterar o telefone de Ana, mostrando antes e depois.
SELECT id_aluno, nome, telefone FROM aluno WHERE cpf = '11111111111';
UPDATE aluno SET telefone = '35999000000' WHERE cpf = '11111111111';
SELECT id_aluno, nome, telefone FROM aluno WHERE cpf = '11111111111';

-- DELETE: excluir somente o registro ficticio reservado para esse teste.
SELECT id_aluno, nome, cpf FROM aluno WHERE cpf = '77777777777';
DELETE FROM aluno WHERE cpf = '77777777777' AND email = 'aluno.excluir@example.test';
SELECT id_aluno, nome, cpf FROM aluno WHERE cpf = '77777777777';

-- Conferencia de volume apos UPDATE e DELETE.
SELECT 'aluno' AS tabela, COUNT(*) AS registros FROM aluno
UNION ALL SELECT 'ficha_saude', COUNT(*) FROM ficha_saude
UNION ALL SELECT 'plano', COUNT(*) FROM plano
UNION ALL SELECT 'matricula', COUNT(*) FROM matricula
UNION ALL SELECT 'instrutor', COUNT(*) FROM instrutor
UNION ALL SELECT 'modalidade', COUNT(*) FROM modalidade
UNION ALL SELECT 'aula', COUNT(*) FROM aula
UNION ALL SELECT 'aluno_aula', COUNT(*) FROM aluno_aula;
