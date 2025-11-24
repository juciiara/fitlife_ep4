-- 04_update_delete.sql
USE fitlife;

-- UPDATES (pelo menos 3)
-- 1) Atualizar plano do aluno 2 para Trimestral (id_plano = 2)
UPDATE aluno
SET id_plano = 2
WHERE id_aluno = 2;

-- 2) Marcar pagamento pendente como pago para um id específico
UPDATE pagamento
SET status_pagamento = 'PAGO', data_pagamento = CURDATE()
WHERE id_pagamento = 2 AND status_pagamento = 'PENDENTE';

-- 3) Atualizar telefone do instrutor
UPDATE instrutor
SET telefone = '(11)99999-0099'
WHERE id_instrutor = 3;

-- DELETES (pelo menos 3) — usar com cuidado
-- 1) Deletar frequência antiga antes de 2020 (exemplo)
DELETE FROM frequencia
WHERE data_entrada < '2020-01-01';

-- 2) Deletar treinos finalizados e sem exercícios associados (exemplo)
DELETE t FROM treino t
LEFT JOIN treino_exercicio te ON t.id_treino = te.id_treino
WHERE te.id_exercicio IS NULL AND t.data_termino IS NOT NULL;

-- 3) Deletar alunos inativos sem pagamentos registrados (exemplo)
DELETE a FROM aluno a
LEFT JOIN pagamento pg ON a.id_aluno = pg.id_aluno
WHERE a.ativo = FALSE AND pg.id_pagamento IS NULL;
