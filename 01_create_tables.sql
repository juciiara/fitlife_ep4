-- 01_create_tables.sql
-- DDL para FitLife (MySQL sintaxe)

CREATE DATABASE IF NOT EXISTS fitlife;
USE fitlife;

-- Tabela Plano
CREATE TABLE IF NOT EXISTS plano (
    id_plano INT AUTO_INCREMENT PRIMARY KEY,
    nome_plano VARCHAR(100) NOT NULL,
    valor_mensalidade DECIMAL(10,2) NOT NULL,
    duracao_meses INT NOT NULL,
    descricao VARCHAR(255),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela Instrutor
CREATE TABLE IF NOT EXISTS instrutor (
    id_instrutor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf CHAR(11) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    especialidade VARCHAR(100),
    contratado_em DATE,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela Aluno
CREATE TABLE IF NOT EXISTS aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf CHAR(11) UNIQUE,
    data_nascimento DATE,
    telefone VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    id_plano INT NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_plano) REFERENCES plano(id_plano)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Tabela Pagamento
CREATE TABLE IF NOT EXISTS pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    periodo_referencia VARCHAR(20),
    status_pagamento VARCHAR(20) DEFAULT 'PAGO', -- PAGO, PENDENTE, ATRASADO
    metodo_pagamento VARCHAR(50),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- Tabela Treino
CREATE TABLE IF NOT EXISTS treino (
    id_treino INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    id_instrutor INT NOT NULL,
    objetivo VARCHAR(150),
    data_inicio DATE,
    data_termino DATE,
    observacoes TEXT,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_instrutor) REFERENCES instrutor(id_instrutor)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Tabela Exercicio
CREATE TABLE IF NOT EXISTS exercicio (
    id_exercicio INT AUTO_INCREMENT PRIMARY KEY,
    nome_exercicio VARCHAR(150) NOT NULL,
    grupo_muscular VARCHAR(100),
    dificuldade VARCHAR(50),
    descricao TEXT
);

-- Tabela Treino_Exercicio (N:N)
CREATE TABLE IF NOT EXISTS treino_exercicio (
    id_treino INT NOT NULL,
    id_exercicio INT NOT NULL,
    ordem INT DEFAULT 1,
    series INT DEFAULT 3,
    repeticoes VARCHAR(50),
    carga_medio VARCHAR(50),
    PRIMARY KEY (id_treino, id_exercicio),
    FOREIGN KEY (id_treino) REFERENCES treino(id_treino)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_exercicio) REFERENCES exercicio(id_exercicio)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Tabela Frequencia
CREATE TABLE IF NOT EXISTS frequencia (
    id_frequencia INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_entrada DATETIME NOT NULL,
    observacao VARCHAR(255),
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- Tabela Relatorio_Desempenho (opcional)
CREATE TABLE IF NOT EXISTS relatorio_desempenho (
    id_relatorio INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_registro DATE NOT NULL,
    peso_kg DECIMAL(5,2),
    altura_cm INT,
    medidas_json TEXT, -- pode armazenar medidas variadas em JSON texto
    observacoes TEXT,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
        ON UPDATE CASCADE ON DELETE CASCADE
);
