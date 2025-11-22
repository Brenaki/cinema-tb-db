CREATE OR REPLACE VIEW "V_FILME_SESSAO" AS
SELECT
    F."titulo"      AS filme,
    C."nome"        AS cinema,
    SA."numero"     AS numero_sala,
    SA."tipo_sala"  AS tipo_sala,
    S."inicio"      AS inicio_sessao,
    S."termino"     AS termino_sessao
FROM "Filme"   F
JOIN "Sessao"  S  ON F."cod_filme"  = S."cod_filme"
JOIN "Sala"    SA ON S."cod_sala"   = SA."cod_sala"
JOIN "Cinema"  C  ON SA."cod_cinema" = C."cod_cinema"
WHERE C."nome" = 'CINE ARAUJO';

CREATE OR REPLACE VIEW "V_CLIENTE_INGRESSO" AS
SELECT
    C."nome"        AS cliente,
    C."cpf"         AS cpf,
    I."cod_ingresso" AS ingresso,
    I."assento"     AS assento,
    I."preco"       AS preco,
    F."titulo"      AS filme,
    S."inicio"      AS inicio_sessao,
    CI."nome"       AS cinema,
    SA."numero"     AS numero_sala
FROM "Cliente"  C
JOIN "Ingresso" I   ON C."cod_cliente" = I."cod_cliente"
JOIN "Sessao"   S   ON I."cod_sessao"  = S."cod_sessao"
JOIN "Filme"    F   ON S."cod_filme"   = F."cod_filme"
JOIN "Sala"     SA  ON S."cod_sala"    = SA."cod_sala"
JOIN "Cinema"   CI  ON SA."cod_cinema" = CI."cod_cinema"
WHERE CI."nome" = 'CINEMARK';

CREATE OR REPLACE VIEW "V_FUNCIONARIO_CINEMA" AS
SELECT DISTINCT
    F."nome"              AS funcionario,
    F."matricula"         AS matricula,
    F."funcao"            AS funcao,
    F."jornada_trabalho"  AS jornada_trabalho,
    C."nome"              AS cinema,
    SA."numero"           AS numero_sala,
    SA."tipo_sala"        AS tipo_sala,
    S."inicio"            AS inicio_sessao
FROM "Funcionario" F
JOIN "Cinema"     C  ON F."cod_cinema"  = C."cod_cinema"
JOIN "Sala"       SA ON C."cod_cinema"  = SA."cod_cinema"
JOIN "Sessao"     S  ON SA."cod_sala"   = S."cod_sala"
WHERE C."nome" = 'CINE ARAUJO';