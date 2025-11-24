-- 03_select_queries.sql
USE fitlife;

-- 1) Lista de alunos com o nome do plano e último pagamento
SELECT a.id_aluno, a.nome AS aluno, p.nome_plano, pg.data_pagamento, pg.valor, pg.status_pagamento
FROM aluno a
JOIN plano p ON a.id_plano = p.id_plano
LEFT JOIN pagamento pg ON pg.id_aluno = a.id_aluno
    AND pg.data_pagamento = (SELECT MAX(data_pagamento) FROM pagamento WHERE id_aluno = a.id_aluno)
ORDER BY a.nome;

-- 2) Consultar treinos com instrutor e número de exercícios
SELECT t.id_treino, a.nome AS aluno, i.nome AS instrutor, t.objetivo,
       COUNT(te.id_exercicio) AS quantidade_exercicios
FROM treino t
JOIN aluno a ON t.id_aluno = a.id_aluno
JOIN instrutor i ON t.id_instrutor = i.id_instrutor
LEFT JOIN treino_exercicio te ON t.id_treino = te.id_treino
GROUP BY t.id_treino, a.nome, i.nome
ORDER BY quantidade_exercicios DESC
LIMIT 10;

-- 3) Alunos com frequência no mês de novembro de 2025
SELECT a.id_aluno, a.nome, COUNT(f.id_frequencia) AS entradas_nov_2025
FROM frequencia f
JOIN aluno a ON f.id_aluno = a.id_aluno
WHERE f.data_entrada BETWEEN '2025-11-01' AND '2025-11-30 23:59:59'
GROUP BY a.id_aluno, a.nome
ORDER BY entradas_nov_2025 DESC;

-- 4) Pagamentos pendentes (com informações de contato do aluno)
SELECT pg.id_pagamento, a.nome, a.email, a.telefone, pg.periodo_referencia, pg.valor, pg.status_pagamento
FROM pagamento pg
JOIN aluno a ON pg.id_aluno = a.id_aluno
WHERE pg.status_pagamento = 'PENDENTE'
ORDER BY pg.data_pagamento;

-- 5) Evolução de peso do aluno (relatório de desempenho) — último 5 registros
SELECT r.id_relatorio, a.nome, r.data_registro, r.peso_kg, r.medidas_json
FROM relatorio_desempenho r
JOIN aluno a ON r.id_aluno = a.id_aluno
WHERE a.id_aluno = 1
ORDER BY r.data_registro DESC
LIMIT 5;
