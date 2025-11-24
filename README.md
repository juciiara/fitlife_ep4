# FitLife — Experiência Prática IV
Projeto: Sistema de Gerenciamento de Academia "FitLife"

Conteúdo do repositório:
- `01_create_tables.sql` — scripts DDL para criação das tabelas.
- `02_insert_data.sql` — scripts INSERT para povoamento inicial.
- `03_select_queries.sql` — consultas SELECT (JOIN, WHERE, ORDER BY, LIMIT, agregações).
- `04_update_delete.sql` — exemplos de UPDATE e DELETE (mínimo 3 updates e 3 deletes).
- Este README — instruções de uso.

## Como usar
1. Abra seu SGBD preferido (MySQL Workbench, pgAdmin). Os scripts foram escritos em SQL compatível com MySQL/MariaDB; pequenas adaptações são necessárias para PostgreSQL (ex.: `AUTO_INCREMENT` -> `SERIAL`, `DATETIME` tipos).
2. Execute `01_create_tables.sql` para criar o esquema.
3. Execute `02_insert_data.sql` para inserir dados de exemplo.
4. Use `03_select_queries.sql` para testar consultas.
5. Use `04_update_delete.sql` para testar operações de modificação.

## Observações de modelagem
- Modelo lógico baseado no minimundo FitLife (Aluno, Instrutor, Plano, Pagamento, Treino, Exercício, Frequência, Treino_Exercicio).
- Relacionamentos principais:
  - Aluno (N) — (1) Plano
  - Aluno (1) — (N) Pagamento
  - Aluno (1) — (N) Treino
  - Instrutor (1) — (N) Treino
  - Treino (N) — (N) Exercício (via Treino_Exercicio)
  - Aluno (1) — (N) Frequência

## Autor
Gerado por ChatGPT para Juciara E. Conceição — ajuste nomes/PK/FK conforme necessidade.
