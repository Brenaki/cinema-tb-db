-- Trigger para validar preço do ingresso
CREATE OR REPLACE FUNCTION fn_validar_preco_ingresso()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.preco IS NULL THEN
        RAISE EXCEPTION 'O preço do ingresso não pode ser nulo';
    END IF;
    IF NEW.preco < 0 THEN
        RAISE EXCEPTION 'O preço do ingresso não pode ser negativo';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tr_ingresso_preco
BEFORE INSERT OR UPDATE ON "Ingresso"
FOR EACH ROW
EXECUTE FUNCTION fn_validar_preco_ingresso();

-- Trigger para validar assento do ingresso
CREATE OR REPLACE FUNCTION fn_validar_assento_ingresso()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.assento IS NULL OR TRIM(NEW.assento) = '' THEN
        RAISE EXCEPTION 'O assento do ingresso não pode ser nulo ou vazio';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tr_ingresso_assento
BEFORE INSERT OR UPDATE ON "Ingresso"
FOR EACH ROW
EXECUTE FUNCTION fn_validar_assento_ingresso();

-- Trigger para validar data de compra do ingresso
CREATE OR REPLACE FUNCTION fn_validar_data_compra_ingresso()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.data_compra IS NULL THEN
        RAISE EXCEPTION 'A data de compra do ingresso não pode ser nula';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tr_ingresso_data_compra
BEFORE INSERT OR UPDATE ON "Ingresso"
FOR EACH ROW
EXECUTE FUNCTION fn_validar_data_compra_ingresso();

-- Trigger para validar forma de pagamento do ingresso
CREATE OR REPLACE FUNCTION fn_validar_forma_pagamento_ingresso()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.forma_pagamento IS NULL OR TRIM(NEW.forma_pagamento) = '' THEN
        RAISE EXCEPTION 'A forma de pagamento do ingresso não pode ser nula ou vazia';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tr_ingresso_forma_pagamento
BEFORE INSERT OR UPDATE ON "Ingresso"
FOR EACH ROW
EXECUTE FUNCTION fn_validar_forma_pagamento_ingresso();

-- Trigger para validar idade do cliente na sessão
CREATE OR REPLACE FUNCTION fn_validar_idade_cliente_sessao()
RETURNS TRIGGER AS $$
DECLARE
    v_data_nascimento DATE;
    v_data_sessao TIMESTAMP;
    v_classificacao VARCHAR(10);
    v_idade INTEGER;
    v_idade_minima INTEGER;
BEGIN
    -- Buscar data de nascimento do cliente
    SELECT data_nascimento INTO v_data_nascimento
    FROM "Cliente"
    WHERE cod_cliente = NEW.cod_cliente;
    
    -- Buscar data e classificação da sessão
    SELECT s.inicio, f.class_ind INTO v_data_sessao, v_classificacao
    FROM "Sessao" s
    JOIN "Filme" f ON s.cod_filme = f.cod_filme
    WHERE s.cod_sessao = NEW.cod_sessao;
    
    -- Validar se data de nascimento existe
    IF v_data_nascimento IS NULL THEN
        RAISE EXCEPTION 'A data de nascimento do cliente não pode ser nula';
    END IF;
    
    -- Validar se cliente nasceu antes da sessão
    IF v_data_nascimento > v_data_sessao::DATE THEN
        RAISE EXCEPTION 'O cliente não pode ter nascido depois da sessão';
    END IF;
    
    -- Calcular idade do cliente na data da sessão
    v_idade := EXTRACT(YEAR FROM AGE(v_data_sessao::DATE, v_data_nascimento));
    
    -- Validar classificação indicativa
    IF v_classificacao = '12' THEN
        v_idade_minima := 12;
    ELSIF v_classificacao = '14' THEN
        v_idade_minima := 14;
    ELSIF v_classificacao = '16' THEN
        v_idade_minima := 16;
    ELSIF v_classificacao = '18' THEN
        v_idade_minima := 18;
    ELSE
        v_idade_minima := 0; -- Livre
    END IF;
    
    -- Verificar se cliente tem idade mínima
    IF v_idade < v_idade_minima THEN
        RAISE EXCEPTION 'O cliente não tem idade mínima (%) para assistir a sessão (classificação: %)', 
            v_idade_minima, v_classificacao;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tr_cliente_idade_sessao
BEFORE INSERT OR UPDATE ON "Ingresso"
FOR EACH ROW
EXECUTE FUNCTION fn_validar_idade_cliente_sessao();