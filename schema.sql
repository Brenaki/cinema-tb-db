CREATE TABLE "Funcionario" (
    "cod_func" SERIAL PRIMARY KEY,
    "cod_cinema" INTEGER NOT NULL,
    "nome" VARCHAR(255) NOT NULL,
    "matricula" VARCHAR(20) UNIQUE NOT NULL,
    "funcao" VARCHAR(60),
    "jornada_trabalho" VARCHAR(40)
);

CREATE TABLE "Cinema" (
    "cod_cinema" SERIAL PRIMARY KEY,
    "nome" VARCHAR(255) NOT NULL,
    "cnpj" VARCHAR(18) UNIQUE NOT NULL
);

CREATE TABLE "Sala" (
    "cod_sala" SERIAL PRIMARY KEY,
    "cod_cinema" INTEGER NOT NULL,
    "numero" INTEGER NOT NULL,
    "tipo_sala" VARCHAR(40),
    "qnt_assentos" INTEGER CHECK ("qnt_assentos" > 0)
);

CREATE TABLE "Distribuidora" (
    "cod_dist" SERIAL PRIMARY KEY,
    "nome" VARCHAR(255) NOT NULL,
    "contato" VARCHAR(120)
);

CREATE TABLE "Filme" (
    "cod_filme" SERIAL PRIMARY KEY,
    "cod_dist" INTEGER NOT NULL,
    "titulo" VARCHAR(255) NOT NULL,
    "genero" VARCHAR(100),
    "class_ind" VARCHAR(10),
    "duracao_min" INTEGER CHECK ("duracao_min" > 0),
    "sinopse" VARCHAR(500)
);

CREATE TABLE "Sessao" (
    "cod_sessao" SERIAL PRIMARY KEY,
    "cod_filme" INTEGER NOT NULL,
    "cod_sala" INTEGER NOT NULL,
    "inicio" TIMESTAMP NOT NULL,
    "termino" TIMESTAMP NOT NULL,
    CHECK ("termino" > "inicio")
);

CREATE TABLE "Cliente" (
    "cod_cliente" SERIAL PRIMARY KEY,
    "cod_cinema" INTEGER NOT NULL,
    "nome" VARCHAR(255) NOT NULL,
    "cpf" VARCHAR(14) UNIQUE NOT NULL,
    "telefone" VARCHAR(20),
    "email" VARCHAR(120),
    "data_nascimento" DATE NOT NULL,
    CHECK ("data_nascimento" < CURRENT_DATE)
);

CREATE TABLE "Ingresso" (
    "cod_ingresso" SERIAL PRIMARY KEY,
    "cod_cliente" INTEGER NOT NULL,
    "cod_sessao" INTEGER NOT NULL,
    "preco" NUMERIC(10,2) NOT NULL CHECK ("preco" >= 0),
    "data_compra" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "forma_pagamento" VARCHAR(50),
    "assento" VARCHAR(10) NOT NULL
);

-- Foreign Keys
ALTER TABLE "Funcionario" 
    ADD CONSTRAINT "fk_funcionario_cinema" 
    FOREIGN KEY ("cod_cinema") 
    REFERENCES "Cinema" ("cod_cinema") 
    ON DELETE CASCADE;

ALTER TABLE "Sala" 
    ADD CONSTRAINT "fk_sala_cinema" 
    FOREIGN KEY ("cod_cinema") 
    REFERENCES "Cinema" ("cod_cinema") 
    ON DELETE CASCADE;

ALTER TABLE "Filme" 
    ADD CONSTRAINT "fk_filme_distribuidora" 
    FOREIGN KEY ("cod_dist") 
    REFERENCES "Distribuidora" ("cod_dist") 
    ON DELETE RESTRICT;

ALTER TABLE "Sessao" 
    ADD CONSTRAINT "fk_sessao_filme" 
    FOREIGN KEY ("cod_filme") 
    REFERENCES "Filme" ("cod_filme") 
    ON DELETE CASCADE;

ALTER TABLE "Sessao" 
    ADD CONSTRAINT "fk_sessao_sala" 
    FOREIGN KEY ("cod_sala") 
    REFERENCES "Sala" ("cod_sala") 
    ON DELETE CASCADE;

ALTER TABLE "Cliente" 
    ADD CONSTRAINT "fk_cliente_cinema" 
    FOREIGN KEY ("cod_cinema") 
    REFERENCES "Cinema" ("cod_cinema") 
    ON DELETE CASCADE;

ALTER TABLE "Ingresso" 
    ADD CONSTRAINT "fk_ingresso_cliente" 
    FOREIGN KEY ("cod_cliente") 
    REFERENCES "Cliente" ("cod_cliente") 
    ON DELETE CASCADE;

ALTER TABLE "Ingresso" 
    ADD CONSTRAINT "fk_ingresso_sessao" 
    FOREIGN KEY ("cod_sessao") 
    REFERENCES "Sessao" ("cod_sessao") 
    ON DELETE CASCADE;

-- Índices para melhorar performance
CREATE INDEX "idx_funcionario_cinema" ON "Funcionario"("cod_cinema");
CREATE INDEX "idx_sala_cinema" ON "Sala"("cod_cinema");
CREATE INDEX "idx_filme_distribuidora" ON "Filme"("cod_dist");
CREATE INDEX "idx_sessao_filme" ON "Sessao"("cod_filme");
CREATE INDEX "idx_sessao_sala" ON "Sessao"("cod_sala");
CREATE INDEX "idx_cliente_cinema" ON "Cliente"("cod_cinema");
CREATE INDEX "idx_ingresso_cliente" ON "Ingresso"("cod_cliente");
CREATE INDEX "idx_ingresso_sessao" ON "Ingresso"("cod_sessao");