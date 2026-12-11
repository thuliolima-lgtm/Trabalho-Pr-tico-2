-- TP2 - Etapa 4 (DCL). Executar somente com conta administrativa.
-- Defina senhas temporarias fortes localmente antes de executar este script.
-- Nao publique nem reutilize as senhas. Substitua os dois valores abaixo.
CREATE USER IF NOT EXISTS 'academia_consulta'@'localhost' IDENTIFIED BY 'DEFINA_SENHA_LOCAL_FORTE_1';
CREATE USER IF NOT EXISTS 'academia_atendente'@'localhost' IDENTIFIED BY 'DEFINA_SENHA_LOCAL_FORTE_2';

GRANT SELECT ON academia_db.aluno TO 'academia_consulta'@'localhost';
GRANT SELECT ON academia_db.matricula TO 'academia_consulta'@'localhost';
GRANT SELECT ON academia_db.plano TO 'academia_consulta'@'localhost';
GRANT SELECT ON academia_db.vw_detalhamento_matriculas TO 'academia_consulta'@'localhost';

GRANT SELECT, INSERT ON academia_db.aluno TO 'academia_atendente'@'localhost';
GRANT SELECT, INSERT ON academia_db.matricula TO 'academia_atendente'@'localhost';
GRANT SELECT ON academia_db.plano TO 'academia_atendente'@'localhost';

-- Concede DELETE temporariamente e revoga em seguida para demonstrar REVOKE.
GRANT DELETE ON academia_db.aluno TO 'academia_atendente'@'localhost';
REVOKE DELETE ON academia_db.aluno FROM 'academia_atendente'@'localhost';

SHOW GRANTS FOR 'academia_consulta'@'localhost';
SHOW GRANTS FOR 'academia_atendente'@'localhost';

-- Testes de acesso: abrir conexao Workbench usando a conta indicada.
-- Como academia_atendente: INSERT em aluno deve funcionar; DELETE deve falhar.
-- Como academia_consulta: SELECT em aluno deve funcionar; INSERT deve falhar.
