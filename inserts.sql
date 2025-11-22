-- CINEMAS --
INSERT INTO "Cinema" ("nome", "cnpj") VALUES 
    ('CINEMARK', '12.345.678/0001-34'),
    ('CINE ARAUJO', '98.765.432/0001-35');

-- SALAS - CINE ARAUJO (cod_cinema = 1) --
INSERT INTO "Sala" ("numero", "tipo_sala", "qnt_assentos", "cod_cinema") VALUES 
    (1, '2D', 100, 1),
    (2, '3D', 120, 1),
    (3, 'VIP', 50, 1),
    (4, 'IMAX', 150, 1);

-- SALAS - CINEMARK (cod_cinema = 2) --
INSERT INTO "Sala" ("numero", "tipo_sala", "qnt_assentos", "cod_cinema") VALUES 
    (1, '4D', 100, 2),
    (2, 'IMAX', 180, 2),
    (3, '4DX', 90, 2),
    (4, 'XTREME', 110, 2),
    (5, 'XTREME 2D', 100, 2),
    (6, 'XTREME 3D', 100, 2),
    (7, 'XTREME 4D', 95, 2),
    (8, 'XTREME IMAX', 200, 2);

-- DISTRIBUIDORAS --
INSERT INTO "Distribuidora" ("nome", "contato") VALUES 
    ('Universal Pictures', 'contato@universal.com'),
    ('Warner Bros', 'contato@warnerbros.com'),
    ('Paramount Pictures', 'contato@paramount.com'),
    ('Sony Pictures', 'contato@sonypictures.com'),
    ('20th Century Fox', 'contato@fox.com'),
    ('Disney', 'contato@disney.com'),
    ('Marvel Studios', 'contato@marvel.com'),
    ('DC Films', 'contato@dcfilms.com'),
    ('Pixar', 'contato@pixar.com'),
    ('Lucasfilm', 'contato@lucasfilm.com');

-- FILMES --
INSERT INTO "Filme" ("titulo", "genero", "class_ind", "duracao_min", "sinopse", "cod_dist") VALUES 
    ('The Dark Knight', 'Ação', '14', 152, 'Batman enfrenta o Joker, um vilão que busca destruir a ordem de Gotham City.', 2),
    ('The Dark Knight Rises', 'Ação', '14', 165, 'Batman retorna para salvar Gotham das mãos do terrorista Bane.', 2),
    ('Inception', 'Ficção Científica', '14', 148, 'Um ladrão que rouba segredos através dos sonhos recebe a tarefa inversa: plantar uma ideia.', 2),
    ('Interstellar', 'Ficção Científica', '12', 169, 'Uma equipe de exploradores viaja através de um buraco de minhoca no espaço.', 2),
    ('Avengers: Endgame', 'Ação', '12', 181, 'Os Vingadores se reúnem para desfazer as ações de Thanos.', 7),
    ('Toy Story 4', 'Animação', 'L', 100, 'Woody e seus amigos embarcam em uma nova aventura com um novo brinquedo.', 9),
    ('Star Wars: A Ascensão Skywalker', 'Ficção Científica', '12', 142, 'A conclusão da saga Skywalker.', 10),
    ('Jurassic World', 'Aventura', '12', 124, 'Um novo parque de dinossauros enfrenta consequências catastróficas.', 1),
    ('Spider-Man: No Way Home', 'Ação', '12', 148, 'Peter Parker lida com as consequências de sua identidade revelada.', 4),
    ('Top Gun: Maverick', 'Ação', '12', 131, 'Maverick retorna como instrutor de pilotos de elite.', 3);

-- FUNCIONÁRIOS - CINE ARAUJO --
INSERT INTO "Funcionario" ("nome", "matricula", "funcao", "jornada_trabalho", "cod_cinema") VALUES 
    ('Carlos Silva', 'MAT001', 'Gerente', '44 horas semanais', 1),
    ('Maria Santos', 'MAT002', 'Atendente', '40 horas semanais', 1),
    ('João Oliveira', 'MAT003', 'Projecionista', '36 horas semanais', 1),
    ('Ana Costa', 'MAT004', 'Bilheteiro', '40 horas semanais', 1);

-- FUNCIONÁRIOS - CINEMARK --
INSERT INTO "Funcionario" ("nome", "matricula", "funcao", "jornada_trabalho", "cod_cinema") VALUES 
    ('Pedro Almeida', 'MAT005', 'Gerente', '44 horas semanais', 2),
    ('Juliana Lima', 'MAT006', 'Atendente', '40 horas semanais', 2),
    ('Roberto Souza', 'MAT007', 'Projecionista', '36 horas semanais', 2),
    ('Fernanda Rocha', 'MAT008', 'Bilheteiro', '40 horas semanais', 2),
    ('Lucas Martins', 'MAT009', 'Atendente', '40 horas semanais', 2),
    ('Camila Ferreira', 'MAT010', 'Supervisor', '44 horas semanais', 2);

-- SESSÕES - Diversas salas e filmes --
INSERT INTO "Sessao" ("inicio", "termino", "cod_filme", "cod_sala") VALUES
('2025-11-22 14:00:00', '2025-11-22 16:32:00', 1, 1),
('2025-11-22 17:00:00', '2025-11-22 19:32:00', 1, 1),
('2025-11-22 20:00:00', '2025-11-22 22:32:00', 1, 1),
('2025-11-22 15:00:00', '2025-11-22 17:45:00', 2, 2),
('2025-11-22 18:30:00', '2025-11-22 21:15:00', 2, 2),
('2025-11-22 19:00:00', '2025-11-22 21:28:00', 3, 3),
('2025-11-22 16:00:00', '2025-11-22 18:49:00', 4, 4),
('2025-11-22 19:30:00', '2025-11-22 22:19:00', 4, 4),
('2025-11-22 14:30:00', '2025-11-22 17:31:00', 5, 5),
('2025-11-22 18:00:00', '2025-11-22 21:01:00', 5, 5),
('2025-11-22 15:00:00', '2025-11-22 16:40:00', 6, 6),
('2025-11-22 17:30:00', '2025-11-22 19:10:00', 6, 6),
('2025-11-22 20:00:00', '2025-11-22 21:40:00', 6, 6),
('2025-11-22 16:00:00', '2025-11-22 18:22:00', 7, 7),
('2025-11-22 19:00:00', '2025-11-22 21:22:00', 7, 7),
('2025-11-22 14:00:00', '2025-11-22 16:04:00', 8, 8),
('2025-11-22 17:00:00', '2025-11-22 19:04:00', 8, 8),
('2025-11-22 20:00:00', '2025-11-22 22:04:00', 8, 8),
('2025-11-22 15:30:00', '2025-11-22 17:58:00', 9, 9),
('2025-11-22 18:30:00', '2025-11-22 20:58:00', 9, 9),
('2025-11-22 16:30:00', '2025-11-22 18:41:00', 10, 10);
    
-- CLIENTES --
INSERT INTO "Cliente" ("nome", "cpf", "telefone", "email", "data_nascimento", "cod_cinema") VALUES 
    ('João Pedro Silva', '123.456.789-01', '(11) 98765-4321', 'joao.silva@email.com', '1995-03-15', 1),
    ('Maria Fernanda Costa', '234.567.890-12', '(11) 98765-4322', 'maria.costa@email.com', '1988-07-22', 1),
    ('Carlos Eduardo Santos', '345.678.901-23', '(11) 98765-4323', 'carlos.santos@email.com', '2000-11-10', 1),
    ('Ana Paula Oliveira', '456.789.012-34', '(11) 98765-4324', 'ana.oliveira@email.com', '1992-05-30', 2),
    ('Roberto Lima Junior', '567.890.123-45', '(11) 98765-4325', 'roberto.lima@email.com', '1985-09-18', 2),
    ('Juliana Almeida', '678.901.234-56', '(11) 98765-4326', 'juliana.almeida@email.com', '1998-12-25', 2),
    ('Pedro Henrique Rocha', '789.012.345-67', '(11) 98765-4327', 'pedro.rocha@email.com', '2003-02-14', 2),
    ('Fernanda Martins', '890.123.456-78', '(11) 98765-4328', 'fernanda.martins@email.com', '1990-08-07', 1),
    ('Lucas Gabriel Souza', '901.234.567-89', '(11) 98765-4329', 'lucas.souza@email.com', '1997-04-20', 2),
    ('Camila Ferreira', '012.345.678-90', '(11) 98765-4330', 'camila.ferreira@email.com', '2005-06-12', 1);

-- INGRESSOS --
INSERT INTO "Ingresso" ("cod_cliente", "cod_sessao", "preco", "data_compra", "forma_pagamento", "assento") VALUES 
    (1, 1, 25.00, '2025-11-20 10:30:00', 'Cartão de Crédito', 'A1'),
    (1, 1, 25.00, '2025-11-20 10:30:00', 'Cartão de Crédito', 'A2'),
    (2, 2, 30.00, '2025-11-21 14:15:00', 'PIX', 'B5'),
    (3, 3, 28.00, '2025-11-21 16:45:00', 'Dinheiro', 'C10'),
    (4, 9, 35.00, '2025-11-20 09:00:00', 'Cartão de Débito', 'D15'),
    (4, 9, 35.00, '2025-11-20 09:00:00', 'Cartão de Débito', 'D16'),
    (5, 10, 40.00, '2025-11-21 11:20:00', 'Cartão de Crédito', 'E20'),
    (6, 11, 22.00, '2025-11-22 08:30:00', 'PIX', 'F8'),
    (7, 14, 32.00, '2025-11-21 19:00:00', 'Cartão de Crédito', 'G12'),
    (8, 6, 45.00, '2025-11-22 10:00:00', 'Cartão de Crédito', 'H5'),
    (9, 18, 28.00, '2025-11-21 15:30:00', 'PIX', 'I18'),
    (10, 11, 22.00, '2025-11-22 07:45:00', 'Dinheiro', 'J22');