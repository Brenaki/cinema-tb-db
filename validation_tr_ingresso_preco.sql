INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, NULL, '2025-11-22 10:00:00', 'Cartão de Crédito', 'Z1');
-- Esperado: ERRO - "O preço do ingresso não pode ser nulo"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, -10.00, '2025-11-22 10:00:00', 'Cartão de Crédito', 'Z2');
-- Esperado: ERRO - "O preço do ingresso não pode ser negativo"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', 'Cartão de Crédito', 'Z3');
-- Esperado: SUCESSO