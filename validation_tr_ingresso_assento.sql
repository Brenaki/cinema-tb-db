INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', 'Cartão de Crédito', NULL);
-- Esperado: ERRO - "O assento do ingresso não pode ser nulo ou vazio"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', 'Cartão de Crédito', '');
-- Esperado: ERRO - "O assento do ingresso não pode ser nulo ou vazio"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', 'Cartão de Crédito', 'Z4');
-- Esperado: SUCESSO