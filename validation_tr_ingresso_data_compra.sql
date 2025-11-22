INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, NULL, 'Cartão de Crédito', 'Z5');
-- Esperado: ERRO - "A data de compra do ingresso não pode ser nula"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, CURRENT_TIMESTAMP, 'Cartão de Crédito', 'Z6');
-- Esperado: SUCESSO