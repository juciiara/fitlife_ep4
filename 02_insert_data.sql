-- 02_insert_data.sql
USE fitlife;

-- Planos
INSERT INTO plano (nome_plano, valor_mensalidade, duracao_meses, descricao)
VALUES
('Mensal', 120.00, 1, 'Plano mensal com acesso livre'),
('Trimestral', 300.00, 3, 'Plano trimestral com desconto'),
('Anual', 1000.00, 12, 'Plano anual com maior desconto');

-- Instrutores
INSERT INTO instrutor (nome, cpf, telefone, email, especialidade, contratado_em)
VALUES
('Paulo Silva','12345678901','(11)99999-0001','paulo.silva@fitlife.com','Musculação','2020-02-10'),
('Mariana Costa','23456789012','(11)99999-0002','mariana.costa@fitlife.com','Pilates','2021-06-15'),
('Carlos Andrade','34567890123','(11)99999-0003','carlos.andrade@fitlife.com','Funcional','2022-01-20');

-- Alunos
INSERT INTO aluno (nome, cpf, data_nascimento, telefone, email, id_plano, ativo)
VALUES
('Maria Souza','11122233344','1990-05-12','(11)98888-0001','maria.souza@example.com',2,TRUE),
('João Pereira','22233344455','1985-09-20','(11)98888-0002','joao.pereira@example.com',1,TRUE),
('Ana Lima','33344455566','1995-11-30','(11)98888-0003','ana.lima@example.com',3,TRUE),
('Bruno Alves','44455566677','1992-03-05','(11)98888-0004','bruno.alves@example.com',1,TRUE);

-- Pagamentos
INSERT INTO pagamento (id_aluno, data_pagamento, valor, periodo_referencia, status_pagamento, metodo_pagamento)
VALUES
(1, '2025-11-05', 300.00, '2025-11', 'PAGO', 'Cartão'),
(2, '2025-11-01', 120.00, '2025-11', 'PENDENTE', 'Boleto'),
(3, '2025-11-02', 1000.00, '2025-11', 'PAGO', 'Cartão'),
(4, '2025-10-28', 120.00, '2025-10', 'ATRASADO', 'Boleto');

-- Exercícios
INSERT INTO exercicio (nome_exercicio, grupo_muscular, dificuldade, descricao)
VALUES
('Agachamento','Pernas','Intermediário','Exercício composto de pernas'),
('Supino','Peito','Intermediário','Desenvolvimento peitoral com barra'),
('Puxada Frente','Costas','Intermediário','Puxada na polia alta'),
('Prancha','Core','Básico','Exercício isométrico para core');

-- Treinos
INSERT INTO treino (id_aluno, id_instrutor, objetivo, data_inicio, data_termino, observacoes)
VALUES
(1, 1, 'Hipertrofia', '2025-11-01', NULL, 'Foco em membros inferiores'),
(2, 2, 'Condicionamento', '2025-10-15', NULL, 'Exercícios aeróbicos e pilates'),
(3, 3, 'Perda de peso', '2025-09-01', '2025-11-01', 'Acompanhamento mensal');

-- Treino_Exercicio (vinculação)
INSERT INTO treino_exercicio (id_treino, id_exercicio, ordem, series, repeticoes, carga_medio)
VALUES
(1,1,1,4,'8-10','60kg'),
(1,2,2,4,'8-10','40kg'),
(2,4,1,3,'60s','--'),
(3,1,1,3,'10-12','50kg');

-- Frequência
INSERT INTO frequencia (id_aluno, data_entrada, observacao)
VALUES
(1, '2025-11-03 08:05:00', NULL),
(1, '2025-11-04 18:20:00', NULL),
(2, '2025-11-02 07:50:00', 'Chegou atrasado'),
(3, '2025-10-30 19:10:00', NULL);

-- Relatório de Desempenho
INSERT INTO relatorio_desempenho (id_aluno, data_registro, peso_kg, altura_cm, medidas_json, observacoes)
VALUES
(1, '2025-09-01', 70.00, 165, '{"cintura":86,"quadril":98}', 'Início do acompanhamento'),
(1, '2025-11-01', 67.00, 165, '{"cintura":82,"quadril":96}', 'Perda de peso observada');
