-- Visualizar todos os dados da view
SELECT * FROM "V_CLIENTE_INGRESSO";

-- Contar quantos ingressos foram vendidos
SELECT COUNT(*) AS total_ingressos FROM "V_CLIENTE_INGRESSO";

-- Ver ingressos de um cliente específico
SELECT * FROM "V_CLIENTE_INGRESSO" WHERE cliente = 'João Pedro Silva';

-- Ver ingressos por filme
SELECT filme, COUNT(*) AS quantidade 
FROM "V_CLIENTE_INGRESSO" 
GROUP BY filme 
ORDER BY quantidade DESC;

-- Ver receita total por filme
SELECT filme, SUM(preco) AS receita_total 
FROM "V_CLIENTE_INGRESSO" 
GROUP BY filme 
ORDER BY receita_total DESC;