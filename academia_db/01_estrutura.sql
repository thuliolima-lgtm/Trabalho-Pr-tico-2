-- TP2 - Sistema de Gerenciamento de Academia
-- Etapa 1 (DER) e Etapa 2 (DDL)
-- MySQL 8.0+
-- Seguro para bancos existentes: nao remove banco nem tabelas.
-- Executar primeiro, com uma conta que tenha permissao CREATE DATABASE.

CREATE DATABASE IF NOT EXISTS academia_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE academia_db;

CREATE TABLE IF NOT EXISTS aluno (
  id_aluno INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  cpf CHAR(11) NOT NULL,
  telefone VARCHAR(20),
  email VARCHAR(120),
  data_nascimento DATE NOT NULL,
  data_cadastro DATE NOT NULL,
  status_aluno ENUM('Ativo', 'Inativo') NOT NULL DEFAULT 'Ativo',
  PRIMARY KEY (id_aluno),
  CONSTRAINT uq_aluno_cpf UNIQUE (cpf),
  CONSTRAINT uq_aluno_email UNIQUE (email),
  CONSTRAINT chk_aluno_nascimento CHECK (data_nascimento < data_cadastro)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ficha_saude (
  id_ficha INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_aluno INT UNSIGNED NOT NULL,
  altura_m DECIMAL(3,2),
  peso_kg DECIMAL(5,2),
  observacoes VARCHAR(500),
  data_atualizacao DATE NOT NULL,
  PRIMARY KEY (id_ficha),
  CONSTRAINT uq_ficha_aluno UNIQUE (id_aluno),
  CONSTRAINT fk_ficha_aluno FOREIGN KEY (id_aluno)
    REFERENCES aluno (id_aluno) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_ficha_altura CHECK (altura_m IS NULL OR altura_m BETWEEN 0.50 AND 2.75),
  CONSTRAINT chk_ficha_peso CHECK (peso_kg IS NULL OR peso_kg BETWEEN 10 AND 400)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS plano (
  id_plano INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nome VARCHAR(60) NOT NULL,
  duracao_meses SMALLINT UNSIGNED NOT NULL,
  valor_mensal DECIMAL(8,2) NOT NULL,
  descricao VARCHAR(250),
  PRIMARY KEY (id_plano),
  CONSTRAINT uq_plano_nome UNIQUE (nome),
  CONSTRAINT chk_plano_duracao CHECK (duracao_meses > 0),
  CONSTRAINT chk_plano_valor CHECK (valor_mensal >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS matricula (
  id_matricula INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_aluno INT UNSIGNED NOT NULL,
  id_plano INT UNSIGNED NOT NULL,
  data_inicio DATE NOT NULL,
  data_fim DATE,
  status_matricula ENUM('Ativa', 'Encerrada', 'Cancelada') NOT NULL,
  forma_pagamento ENUM('Dinheiro', 'Pix', 'Cartao', 'Boleto') NOT NULL,
  PRIMARY KEY (id_matricula),
  KEY ix_matricula_aluno (id_aluno),
  KEY ix_matricula_plano (id_plano),
  CONSTRAINT fk_matricula_aluno FOREIGN KEY (id_aluno)
    REFERENCES aluno (id_aluno) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_matricula_plano FOREIGN KEY (id_plano)
    REFERENCES plano (id_plano) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_matricula_datas CHECK (data_fim IS NULL OR data_fim >= data_inicio)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS instrutor (
  id_instrutor INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  cref VARCHAR(20) NOT NULL,
  telefone VARCHAR(20),
  email VARCHAR(120),
  especialidade VARCHAR(80),
  PRIMARY KEY (id_instrutor),
  CONSTRAINT uq_instrutor_cref UNIQUE (cref),
  CONSTRAINT uq_instrutor_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS modalidade (
  id_modalidade INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nome VARCHAR(60) NOT NULL,
  descricao VARCHAR(250),
  PRIMARY KEY (id_modalidade),
  CONSTRAINT uq_modalidade_nome UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS aula (
  id_aula INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_modalidade INT UNSIGNED NOT NULL,
  id_instrutor INT UNSIGNED NOT NULL,
  dia_semana ENUM('Segunda', 'Terca', 'Quarta', 'Quinta', 'Sexta', 'Sabado', 'Domingo') NOT NULL,
  horario TIME NOT NULL,
  capacidade SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_aula),
  KEY ix_aula_modalidade (id_modalidade),
  KEY ix_aula_instrutor (id_instrutor),
  CONSTRAINT fk_aula_modalidade FOREIGN KEY (id_modalidade)
    REFERENCES modalidade (id_modalidade) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_aula_instrutor FOREIGN KEY (id_instrutor)
    REFERENCES instrutor (id_instrutor) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_aula_capacidade CHECK (capacidade > 0)
) ENGINE=InnoDB;

-- Tabela associativa que resolve ALUNO N:N AULA.
CREATE TABLE IF NOT EXISTS aluno_aula (
  id_aluno INT UNSIGNED NOT NULL,
  id_aula INT UNSIGNED NOT NULL,
  data_inscricao DATE NOT NULL,
  presenca BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (id_aluno, id_aula),
  KEY ix_aluno_aula_aula (id_aula),
  CONSTRAINT fk_aluno_aula_aluno FOREIGN KEY (id_aluno)
    REFERENCES aluno (id_aluno) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_aluno_aula_aula FOREIGN KEY (id_aula)
    REFERENCES aula (id_aula) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Conferencia da estrutura criada.
SELECT DATABASE() AS banco_selecionado;
SHOW TABLES;
