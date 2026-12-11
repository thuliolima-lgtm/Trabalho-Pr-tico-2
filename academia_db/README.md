# Sistema de Gerenciamento de Academia - TP2

Projeto MySQL para o schema `academia_db`, preparado para MySQL Workbench.
Todos os registros de exemplo sao ficticios. Nenhum script remove o schema.

## Ordem de execucao

1. `01_estrutura.sql` - cria o schema e as oito tabelas.
2. `02_dados_dml.sql` - popula dados ficticios e demonstra INSERT, UPDATE e DELETE.
3. `03_consultas_views_procedures.sql` - executa consultas, cria/consulta views e cria/testa procedures.
4. `04_testes_negativos.sql` - contem instrucoes que devem falhar (FK e CHECK); execute uma por vez.
5. `05_permissoes.sql` - cria perfis e aplica GRANT/REVOKE; substitua as senhas de exemplo por senhas temporarias fortes antes de executar.
6. `06_testes_permissoes.sql` - execute os blocos em conexoes separadas usando os perfis correspondentes.

## Modelo

Tabelas: `aluno`, `ficha_saude`, `plano`, `matricula`, `instrutor`, `modalidade`, `aula` e `aluno_aula`.

Relacionamentos: aluno 1:1 ficha_saude; aluno 1:N matricula; plano 1:N matricula; instrutor 1:N aula; modalidade 1:N aula; aluno N:N aula, resolvido por `aluno_aula` com chave primaria composta.

O DER editavel esta em `DER.mmd`. O relatorio esta em `relatorio_tp2.html` e `relatorio_tp2.pdf`.

## Testes realizados no MySQL Workbench

- As oito tabelas, dados de exemplo, cinco consultas, duas views e duas procedures foram executados.
- Testes de integridade rejeitaram FK invalida (erro 1452) e CHECK violado (erro 3819), conforme esperado.
- DCL foi executado e `SHOW GRANTS` conferiu os privilegios dos dois perfis. A verificacao de operacoes conectando como cada perfil ainda precisa ser feita com `06_testes_permissoes.sql`.
- Versao observada na sessao: `26.10.0`.

O TP2 pede tambem um video de ate cinco minutos, a ser gravado pelo grupo. Os nomes dos integrantes ainda devem ser adicionados ao relatorio.
