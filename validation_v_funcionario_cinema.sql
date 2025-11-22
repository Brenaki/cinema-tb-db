-- Visualizar todos os dados da view
SELECT * FROM "V_FUNCIONARIO_CINEMA";

-- Contar funcionários por função
SELECT funcao, COUNT(*) AS quantidade 
FROM "V_FUNCIONARIO_CINEMA" 
GROUP BY funcao;

-- Listar apenas gerentes
SELECT * FROM "V_FUNCIONARIO_CINEMA" WHERE funcao = 'Gerente';

-- Ver funcionários e suas sessões
SELECT DISTINCT funcionario, matricula, funcao, numero_sala, tipo_sala
FROM "V_FUNCIONARIO_CINEMA"
ORDER BY funcionario;