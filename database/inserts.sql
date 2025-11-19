-- ========================================
-- ECOTEXT DATABASE - DADOS DE EXEMPLO
-- Inserção de dados realistas para demonstração
-- ========================================

-- ========================================
-- CATEGORIAS DE TUTORIAIS
-- ========================================
INSERT INTO categorias (nome, descricao, icone) VALUES
('Bolsas e Acessórios', 'Criação de bolsas ecológicas, carteiras e acessórios funcionais', 'shopping-bag'),
('Decoração', 'Itens decorativos para casa como almofadas, tapetes e cortinas', 'home'),
('Organização', 'Organizadores, cestos e soluções práticas para o dia a dia', 'package'),
('Vestuário', 'Roupas customizadas, aventais e peças de vestuário criativas', 'shirt'),
('Brinquedos', 'Brinquedos sustentáveis e educativos para crianças', 'puzzle');

-- ========================================
-- USUÁRIOS DO SISTEMA
-- ========================================
INSERT INTO usuarios (nome, email, senha, pontos_xp, nivel, ultimo_acesso, ativo) VALUES
('Maria Silva Santos', 'maria.silva@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 150, 2, '2025-11-15 14:30:00', 1),
('João Pedro Oliveira', 'joao.pedro@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 80, 1, '2025-11-16 09:15:00', 1),
('Ana Carolina Costa', 'ana.costa@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 220, 3, '2025-11-17 16:45:00', 1),
('Carlos Eduardo Lima', 'carlos.lima@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 45, 1, '2025-11-14 11:20:00', 1),
('Fernanda Almeida', 'fernanda.almeida@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 190, 2, '2025-11-17 10:30:00', 1),
('Ricardo Souza', 'ricardo.souza@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 310, 4, '2025-11-17 18:00:00', 1),
('Juliana Martins', 'juliana.martins@email.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 125, 2, '2025-11-16 15:10:00', 1);

-- ========================================
-- TUTORIAIS DE REUTILIZAÇÃO
-- ========================================

-- Tutorial 1: Ecobag de Camiseta Velha
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Ecobag de Camiseta Velha', 'Transforme camisetas antigas em bolsas ecológicas reutilizáveis perfeitas para compras. Uma alternativa sustentável às sacolas plásticas que pode economizar até 500 sacolas plásticas por ano.', 1, 'Fácil', 30, 10, 45, 320, 'Evita o descarte de 1 camiseta e economiza aproximadamente 500 sacolas plásticas por ano', 1);

-- Tutorial 2: Almofada Decorativa com Retalhos
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Almofada Decorativa com Retalhos', 'Crie almofadas únicas e coloridas utilizando retalhos de tecidos diversos. Técnica de patchwork simples para decorar sua casa com estilo sustentável.', 2, 'Médio', 120, 20, 67, 280, 'Reutiliza aproximadamente 15-20 retalhos de tecido que iriam para o lixo', 1);

-- Tutorial 3: Tapete de Tiras de Camisetas
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Tapete de Tiras de Camisetas', 'Produza tapetes confortáveis e resistentes através da técnica de trançado com tiras de camisetas velhas. Ideal para banheiro, cozinha ou entrada de casa.', 2, 'Médio', 180, 20, 89, 410, 'Transforma 8-10 camisetas velhas em produto funcional, evitando descarte em aterros', 1);

-- Tutorial 4: Porta-Lápis de Jeans Reciclado
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Porta-Lápis de Jeans Reciclado', 'Reaproveite bolsos de calças jeans para criar organizadores charmosos e funcionais para seu escritório ou quarto.', 3, 'Fácil', 45, 10, 52, 195, 'Reutiliza 1 calça jeans, economizando 1.800 litros de água usados na produção', 1);

-- Tutorial 5: Organizador de Gavetas
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Organizador de Gavetas com Caixas de Tecido', 'Construa divisórias práticas para organizar gavetas utilizando papelão e sobras de tecidos. Solução sustentável e customizável.', 3, 'Fácil', 60, 10, 38, 175, 'Reutiliza retalhos de tecido e papelão, evitando compra de organizadores plásticos', 1);

-- Tutorial 6: Puff Rústico com Roupas Velhas
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Puff Rústico com Enchimento de Roupas Velhas', 'Crie um puff confortável e estiloso usando roupas velhas como enchimento. Técnica de costura intermediária com resultado profissional.', 2, 'Difícil', 240, 30, 94, 520, 'Reutiliza até 5kg de roupas velhas como enchimento, evitando descarte', 1);

-- Tutorial 7: Cortina de Retalhos Coloridos
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Cortina de Retalhos Coloridos', 'Produza cortinas decorativas vibrantes unindo retalhos de diferentes tecidos. Perfeito para dar vida a qualquer ambiente.', 2, 'Médio', 150, 20, 71, 295, 'Reutiliza 30-40 retalhos de tecido em projeto decorativo durável', 1);

-- Tutorial 8: Cesto Organizador de Tecido
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Cesto Organizador Estruturado', 'Confeccione cestos organizadores resistentes com estrutura firme, ideais para brinquedos, roupas ou utensílios domésticos.', 3, 'Médio', 90, 20, 56, 240, 'Reutiliza tecidos diversos e evita compra de cestos plásticos industrializados', 1);

-- Tutorial 9: Avental Criativo Customizado
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Avental Criativo para Cozinha', 'Transforme toalhas de mesa antigas em aventais práticos e estilosos para cozinha. Adicione bolsos e detalhes personalizados.', 4, 'Fácil', 75, 10, 43, 180, 'Reutiliza 1 toalha de mesa ou tecido grande, evitando descarte', 1);

-- Tutorial 10: Tapete de Crochê com Malha Reciclada
INSERT INTO tutoriais (titulo, descricao, categoria_id, dificuldade, tempo_estimado, xp_recompensa, curtidas, visualizacoes, impacto_ambiental, ativo) VALUES
('Tapete de Crochê com Fio de Malha', 'Aprenda a fazer fio de malha a partir de camisetas e crie tapetes de crochê modernos e sustentáveis.', 2, 'Difícil', 300, 30, 102, 450, 'Transforma 12-15 camisetas em fio de malha artesanal para projeto durável', 1);

-- ========================================
-- MATERIAIS DOS TUTORIAIS
-- ========================================

-- Materiais: Ecobag de Camiseta Velha (tutorial_id = 1)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(1, 'Camiseta velha tamanho M ou G', '1', 'unidade', 'Preferencialmente de algodão'),
(1, 'Tesoura', '1', 'unidade', 'Tesoura bem afiada'),
(1, 'Régua', '1', 'unidade', 'Para medidas precisas'),
(1, 'Agulha e linha', '1', 'conjunto', 'Linha da cor da camiseta (opcional)');

-- Materiais: Almofada Decorativa (tutorial_id = 2)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(2, 'Retalhos de tecido variados', '20', 'unidades', 'Mínimo 15x15cm cada'),
(2, 'Tecido para forro', '50x50', 'cm', 'Tecido liso para a parte de trás'),
(2, 'Enchimento de fibra', '300', 'gramas', 'Fibra siliconada ou retalhos pequenos'),
(2, 'Linha de costura', '1', 'carretel', 'Cor neutra'),
(2, 'Máquina de costura', '1', 'unidade', 'Ou agulha para costura manual'),
(2, 'Alfinetes', '1', 'caixa', 'Para fixar os retalhos');

-- Materiais: Tapete de Tiras (tutorial_id = 3)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(3, 'Camisetas velhas', '8-10', 'unidades', 'Cores variadas ficam mais bonitas'),
(3, 'Tesoura grande', '1', 'unidade', 'Para cortar as tiras'),
(3, 'Base antiderrapante', '1', 'unidade', 'Opcional para segurança'),
(3, 'Agulha grossa', '1', 'unidade', 'Para finalizar as pontas');

-- Materiais: Porta-Lápis de Jeans (tutorial_id = 4)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(4, 'Calça jeans velha', '1', 'unidade', 'Usar a parte do bolso'),
(4, 'Lata vazia (tipo lata de leite)', '1', 'unidade', 'Limpa e sem rótulo'),
(4, 'Cola quente', '1', 'bastão', 'Para fixar o tecido'),
(4, 'Tesoura', '1', 'unidade', NULL),
(4, 'Fita decorativa', '1', 'metro', 'Opcional para acabamento');

-- Materiais: Organizador de Gavetas (tutorial_id = 5)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(5, 'Caixas de papelão pequenas', '4-6', 'unidades', 'Tamanho de caixa de sapato'),
(5, 'Retalhos de tecido', '1', 'metro', 'Para revestir as caixas'),
(5, 'Cola branca', '1', 'frasco', 'Cola de tecido ou PVA'),
(5, 'Tesoura e régua', '1', 'conjunto', NULL);

-- Materiais: Puff Rústico (tutorial_id = 6)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(6, 'Roupas velhas para enchimento', '5', 'kg', 'Camisetas, blusas, meias'),
(6, 'Tecido resistente para capa', '1.5', 'metro', 'Lona, jeans ou tecido grosso'),
(6, 'Zíper grande', '1', 'unidade', '50cm para manutenção'),
(6, 'Linha grossa', '1', 'carretel', 'Para costura reforçada'),
(6, 'Máquina de costura', '1', 'unidade', 'Indispensável para este projeto');

-- Materiais: Cortina de Retalhos (tutorial_id = 7)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(7, 'Retalhos de tecido', '30-40', 'unidades', 'Tamanhos variados'),
(7, 'Forro para cortina', '2', 'metros', 'Tecido leve'),
(7, 'Argolas para cortina', '10-12', 'unidades', 'Depende da largura da janela'),
(7, 'Linha de costura', '2', 'carretéis', 'Cores neutras'),
(7, 'Fita de viés', '3', 'metros', 'Para acabamento');

-- Materiais: Cesto Organizador (tutorial_id = 8)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(8, 'Tecido externo decorado', '0.5', 'metro', 'Estampa de sua escolha'),
(8, 'Tecido interno (forro)', '0.5', 'metro', 'Cor lisa'),
(8, 'Entretela rígida', '0.5', 'metro', 'Para estrutura'),
(8, 'Linha de costura', '1', 'carretel', NULL),
(8, 'Tesoura e alfinetes', '1', 'conjunto', NULL);

-- Materiais: Avental Criativo (tutorial_id = 9)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(9, 'Toalha de mesa antiga', '1', 'unidade', 'Tamanho médio/grande'),
(9, 'Tecido para alças', '1', 'metro', 'Resistente'),
(9, 'Viés para acabamento', '2', 'metros', 'Cor combinando'),
(9, 'Bolso de jeans velho', '2', 'unidades', 'Opcional para funcionalidade'),
(9, 'Linha de costura', '1', 'carretel', NULL);

-- Materiais: Tapete de Crochê (tutorial_id = 10)
INSERT INTO materiais (tutorial_id, nome, quantidade, unidade, observacao) VALUES
(10, 'Camisetas de malha', '12-15', 'unidades', 'Para fazer fio de malha'),
(10, 'Agulha de crochê', '1', 'unidade', 'Número 10 ou 12'),
(10, 'Tesoura', '1', 'unidade', 'Para cortar as camisetas'),
(10, 'Base antiderrapante', '1', 'unidade', 'Opcional');

-- ========================================
-- PASSOS DOS TUTORIAIS
-- ========================================

-- Passos: Ecobag de Camiseta (tutorial_id = 1)
INSERT INTO passos_tutorial (tutorial_id, numero_passo, titulo, descricao, dica) VALUES
(1, 1, 'Preparar a camiseta', 'Estenda a camiseta sobre uma superfície plana e alise bem. Certifique-se de que não há rugas ou dobras.', 'Escolha camisetas de algodão puro, pois são mais resistentes'),
(1, 2, 'Cortar as mangas', 'Com a tesoura, corte completamente as duas mangas da camiseta, criando a abertura da bolsa.', 'Corte cerca de 3cm além da costura da manga para um acabamento melhor'),
(1, 3, 'Cortar o decote', 'Corte o decote da camiseta em formato de U, criando as alças da ecobag. Quanto mais largo o corte, mais confortável será para carregar.', 'Teste o tamanho das alças antes de cortar definitivamente'),
(1, 4, 'Fechar a parte inferior', 'Vire a camiseta do avesso e faça a bainha inferior. Dobre cerca de 2cm e costure ou amarre firmemente.', 'Se não quiser costurar, faça nós com as franjas da parte inferior'),
(1, 5, 'Finalizar', 'Vire a ecobag do direito, verifique a resistência das costuras e está pronta para usar!', 'Lave antes do primeiro uso para remover resíduos');

-- Passos: Almofada Decorativa (tutorial_id = 2) 
INSERT INTO passos_tutorial (tutorial_id, numero_passo, titulo, descricao, dica) VALUES
(2, 1, 'Selecionar e cortar retalhos', 'Separe os retalhos em um esquema de cores harmônico. Corte todos em quadrados de 10x10cm.', 'Use um molde de papelão para garantir que todos fiquem do mesmo tamanho'),
(2, 2, 'Organizar o layout', 'Disponha os quadrados sobre uma superfície plana criando o padrão desejado (5x5 quadrados para almofada de 50cm).', 'Tire uma foto do layout para não esquecer a ordem'),
(2, 3, 'Costurar os quadrados em tiras', 'Costure os quadrados em fileiras horizontais, juntando lado a lado com costura reta.', 'Use margem de costura de 1cm para todas as emendas'),
(2, 4, 'Unir as tiras', 'Una as fileiras horizontais costurando-as uma à outra, formando o painel frontal da almofada.', 'Passe com ferro entre cada costura para ficar mais plano'),
(2, 5, 'Montar a almofada', 'Una o painel de patchwork ao tecido do forro, deixando uma abertura para o enchimento.', 'Deixe uma abertura de 20cm em um dos lados'),
(2, 6, 'Encher e finalizar', 'Vire do lado certo, preencha com fibra e feche a abertura com costura invisível.', 'Distribua bem o enchimento nos cantos antes de fechar');

-- Passos: Tapete de Tiras (tutorial_id = 3)
INSERT INTO passos_tutorial (tutorial_id, numero_passo, titulo, descricao, dica) VALUES
(3, 1, 'Preparar as camisetas', 'Corte as camisetas em tiras contínuas de aproximadamente 3-4cm de largura, começando pela bainha inferior.', 'Estique levemente as tiras para que enrolem nas bordas'),
(3, 2, 'Criar a trança base', 'Una 3 tiras e comece a trançar firmemente. Quando acabar uma tira, emende outra costurando as pontas.', 'Faça uma trança bem apertada para o tapete ficar firme'),
(3, 3, 'Formar o tapete circular', 'Enrole a trança em formato de espiral, costurando as voltas umas às outras com agulha e linha grossa.', 'Costure sempre pelo lado de baixo para não aparecer'),
(3, 4, 'Continuar até o tamanho desejado', 'Continue trançando e enrolando até atingir o diâmetro desejado (geralmente 60-80cm).', 'Alterne cores das tiras para criar padrões interessantes'),
(3, 5, 'Finalizar', 'Ao terminar, esconda a ponta final da trança costurando-a por baixo. Corte excessos.', 'Aplique base antiderrapante no verso para segurança');

-- ========================================
-- PROGRESSO DOS USUÁRIOS
-- ========================================
INSERT INTO progresso_usuarios (usuario_id, tutorial_id, concluido, data_inicio, data_conclusao, avaliacao, comentario) VALUES
(1, 1, 1, '2025-11-01 10:00:00', '2025-11-01 11:00:00', 5, 'Tutorial muito claro! Fiz 3 ecobags para minha família.'),
(1, 4, 1, '2025-11-05 14:00:00', '2025-11-05 15:30:00', 4, 'Ficou lindo! Usei para organizar meu escritório.'),
(1, 5, 1, '2025-11-10 09:00:00', '2025-11-10 10:30:00', 5, 'Projeto rápido e muito útil!'),
(2, 1, 1, '2025-11-12 16:00:00', '2025-11-12 16:45:00', 4, 'Ótimo para iniciantes.'),
(2, 9, 1, '2025-11-14 11:00:00', '2025-11-14 13:00:00', 5, 'Fiz para presente, ficou perfeito!'),
(3, 2, 1, '2025-11-03 08:00:00', '2025-11-03 12:00:00', 5, 'Adorei trabalhar com patchwork!'),
(3, 3, 1, '2025-11-08 10:00:00', '2025-11-08 14:00:00', 4, 'Deu trabalho mas valeu a pena.'),
(3, 6, 1, '2025-11-15 09:00:00', '2025-11-15 14:00:00', 5, 'Projeto mais complexo mas resultado incrível!'),
(4, 1, 1, '2025-11-13 15:00:00', '2025-11-13 15:45:00', 4, 'Primeira tentativa, ficou bom!'),
(5, 1, 1, '2025-11-02 10:00:00', '2025-11-02 10:50:00', 5, 'Super prático!'),
(5, 2, 1, '2025-11-07 14:00:00', '2025-11-07 17:30:00', 5, 'Meu projeto favorito até agora!'),
(5, 4, 1, '2025-11-11 16:00:00', '2025-11-11 17:15:00', 4, 'Útil para organização.'),
(6, 1, 1, '2025-10-28 09:00:00', '2025-10-28 09:40:00', 5, NULL),
(6, 2, 1, '2025-10-30 10:00:00', '2025-10-30 14:00:00', 5, 'Excelente!'),
(6, 3, 1, '2025-11-02 08:00:00', '2025-11-02 12:30:00', 4, NULL),
(6, 4, 1, '2025-11-05 15:00:00', '2025-11-05 16:00:00', 5, NULL),
(6, 5, 1, '2025-11-08 11:00:00', '2025-11-08 12:30:00', 4, NULL),
(6, 6, 1, '2025-11-12 09:00:00', '2025-11-12 14:00:00', 5, 'Projeto desafiador!'),
(6, 8, 1, '2025-11-14 13:00:00', '2025-11-14 15:00:00', 5, NULL),
(7, 1, 1, '2025-11-06 10:00:00', '2025-11-06 10:50:00', 5, 'Maravilhoso!'),
(7, 9, 1, '2025-11-10 14:00:00', '2025-11-10 16:00:00', 4, 'Bom para dar de presente.');

-- ========================================
-- CURTIDAS EM TUTORIAIS
-- ========================================
INSERT INTO curtidas_tutoriais (usuario_id, tutorial_id) VALUES
(1, 1), (1, 2), (1, 4), (1, 5), (1, 8),
(2, 1), (2, 3), (2, 9),
(3, 2), (3, 3), (3, 6), (3, 10),
(4, 1), (4, 4), (4, 7),
(5, 1), (5, 2), (5, 3), (5, 4), (5, 5),
(6, 1), (6, 2), (6, 3), (6, 4), (6, 6), (6, 8), (6, 10),
(7, 1), (7, 5), (7, 9);

-- ========================================
-- ESTATÍSTICAS AMBIENTAIS
-- ========================================
INSERT INTO estatisticas_ambientais (titulo, valor, unidade, descricao, fonte, ano_referencia, categoria) VALUES
('Produção Global de Têxteis', '100 bilhões', 'peças/ano', 'Quantidade de peças de roupa produzidas anualmente no mundo', 'Ellen MacArthur Foundation', 2023, 'Produção'),
('Descarte em Aterros', '85%', 'porcentagem', 'Percentual de têxteis que vão para aterros sanitários ou são incinerados', 'ABIT - Associação Brasileira da Indústria Têxtil', 2023, 'Descarte'),
('Emissões de CO2', '1,2 bilhões', 'toneladas/ano', 'Emissões anuais de dióxido de carbono da indústria têxtil global', 'UNCTAD', 2022, 'Emissões'),
('Consumo de Água', '79 bilhões', 'm³/ano', 'Volume de água consumido pela indústria têxtil anualmente', 'World Bank', 2023, 'Recursos Hídricos'),
('Poluição de Águas', '20%', 'porcentagem', 'Percentual da poluição industrial de água causada pela indústria têxtil', 'ONU Meio Ambiente', 2023, 'Poluição'),
('Microplásticos Liberados', '500.000', 'toneladas/ano', 'Quantidade de microplásticos liberados por lavagens de roupas sintéticas', 'IUCN - União Internacional para Conservação da Natureza', 2023, 'Poluição'),
('Tempo de Decomposição', '200', 'anos', 'Tempo médio para decomposição completa de fibras sintéticas', 'EPA - Environmental Protection Agency', 2022, 'Decomposição'),
('Uso de Pesticidas', '16%', 'porcentagem', 'Percentual global de pesticidas usado no cultivo de algodão', 'WWF - World Wildlife Fund', 2023, 'Agricultura');

-- ========================================
-- FIM DAS INSERÇÕES
-- ========================================

-- Verificação: Contar registros inseridos
SELECT 'Categorias' AS tabela, COUNT(*) AS total FROM categorias
UNION ALL
SELECT 'Usuários', COUNT(*) FROM usuarios
UNION ALL
SELECT 'Tutoriais', COUNT(*) FROM tutoriais
UNION ALL
SELECT 'Materiais', COUNT(*) FROM materiais
UNION ALL
SELECT 'Passos', COUNT(*) FROM passos_tutorial
UNION ALL
SELECT 'Progresso', COUNT(*) FROM progresso_usuarios
UNION ALL
SELECT 'Curtidas', COUNT(*) FROM curtidas_tutoriais
UNION ALL
SELECT 'Estatísticas', COUNT(*) FROM estatisticas_ambientais;