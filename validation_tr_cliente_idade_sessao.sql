-- Primeiro, inserir um cliente menor de idade
INSERT INTO "Cliente" ("nome", "cpf", "telefone", "email", "data_nascimento", "cod_cinema")
VALUES ('Criança Teste', '111.111.111-11', '(11) 99999-9999', 'crianca@test.com', '2015-01-01', 1);

-- Tentar comprar ingresso para filme +18 (The Dark Knight - cod_filme = 1)
INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (
    (SELECT cod_cliente FROM "Cliente" WHERE cpf = '111.111.111-11'),
    1,
    25.00,
    '2025-11-22 10:00:00',
    'Cartão de Crédito',
    'Z10'
);
-- Esperado: ERRO - "O cliente não tem idade mínima (14) para assistir a sessão"

-- Cliente adulto comprando ingresso para filme +14
INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (1, 1, 25.00, '2025-11-22 10:00:00', 'Cartão de Crédito', 'Z11');
-- Esperado: SUCESSO (cliente cod_cliente=1 nasceu em 1995, tem mais de 14 anos)

-- Inserir cliente sem data de nascimento
INSERT INTO "Cliente" ("nome", "cpf", "telefone", "email", "data_nascimento", "cod_cinema")
VALUES ('Cliente Sem Data', '222.222.222-22', '(11) 99999-9998', 'semdata@test.com', NULL, 1);

-- Tentar comprar ingresso
INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento")
VALUES (
    (SELECT cod_cliente FROM "Cliente" WHERE cpf = '222.222.222-22'),
    1,
    25.00,
    '2025-11-22 10:00:00',
    'Cartão de Crédito',
    'Z12'
);
-- Esperado: ERRO - "A data de nascimento do cliente não pode ser nula"