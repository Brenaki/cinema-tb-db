INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', NULL, 'Z7');
-- Esperado: ERRO - "A forma de pagamento do ingresso não pode ser nula ou vazia"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', '', 'Z8');
-- Esperado: ERRO - "A forma de pagamento do ingresso não pode ser nula ou vazia"

INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', 'PIX', 'Z9');
-- Esperado: SUCESSO