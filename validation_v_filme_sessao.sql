-- Visualizar todos os dados da view
SELECT * FROM "V_FILME_SESSAO";

-- Contar quantas sessões existem
SELECT COUNT(*) AS total_sessoes FROM "V_FILME_SESSAO";

-- Filtrar por filme específico
SELECT * FROM "V_FILME_SESSAO" WHERE filme = 'Toy Story 4';

-- Ordenar por horário de início
SELECT * FROM "V_FILME_SESSAO" ORDER BY inicio_sessao;