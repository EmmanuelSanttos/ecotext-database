-- ========================================
-- ECOTEXT DATABASE - CONSULTAS SQL
-- Demonstração de operações SELECT, UPDATE, DELETE
-- ========================================

-- ========================================
-- CONSULTAS SELECT SIMPLES
-- ========================================

-- Consulta 1: Listar todos os tutoriais ativos
SELECT 
    id,
    titulo,
    dificuldade,
    tempo_estimado,
    xp_recompensa,
    curtidas
FROM tutoriais
WHERE ativo = 1
ORDER BY curtidas DESC;

-- Consulta 2: Listar usuários por pontuação XP
SELECT 
    nome,
    email,
    pontos_xp,
    nivel,
    data_cadastro
FROM usuarios
WHERE ativo = 1
ORDER BY pontos_xp DESC
LIMIT 10;

-- Consulta 3: Materiais necessários para um tutorial específico
SELECT 
    nome,
    quantidade,
    unidade,
    observacao
FROM materiais
WHERE tutorial_id = 2
ORDER BY id;

-- ========================================
-- CONSULTAS COM JOIN
-- ========================================

-- Consulta 4: Tutoriais com suas categorias e total de materiais
SELECT 
    t.id,
    t.titulo,
    c.nome AS categoria,
    t.dificuldade,
    t.tempo_estimado,
    COUNT(m.id) AS total_materiais,
    t.curtidas
FROM tutoriais t
INNER JOIN categorias c ON t.categoria_id = c.id
LEFT JOIN materiais m ON t.id = m.tutorial_id
WHERE t.ativo = 1
GROUP BY t.id, t.titulo, c.nome, t.dificuldade, t.tempo_estimado, t.curtidas
ORDER BY t.curtidas DESC;

-- Consulta 5: Progresso completo de um usuário específico
SELECT 
    u.nome AS usuario,
    t.titulo AS tutorial,
    c.nome AS categoria,
    t.dificuldade,
    t.xp_recompensa AS xp_ganho,
    p.concluido,
    p.data_inicio,
    p.data_conclusao,
    p.avaliacao,
    p.comentario
FROM progresso_usuarios p
INNER JOIN usuarios u ON p.usuario_id = u.id
INNER JOIN tutoriais t ON p.tutorial_id = t.id
INNER JOIN categorias c ON t.categoria_id = c.id
WHERE u.id = 1
ORDER BY p.data_inicio DESC;

-- Consulta 6: Tutoriais mais populares com estatísticas completas
SELECT 
    t.id,
    t.titulo,
    c.nome AS categoria,
    t.dificuldade,
    t.curtidas,
    t.visualizacoes,
    COUNT(DISTINCT p.usuario_id) AS usuarios_concluiram,
    AVG(p.avaliacao) AS avaliacao_media,
    COUNT(DISTINCT m.id) AS total_materiais
FROM tutoriais t
INNER JOIN categorias c ON t.categoria_id = c.id
LEFT JOIN progresso_usuarios p ON t.id = p.tutorial_id AND p.concluido = 1
LEFT JOIN materiais m ON t.id = m.tutorial_id
WHERE t.ativo = 1
GROUP BY t.id, t.titulo, c.nome, t.dificuldade, t.curtidas, t.visualizacoes
ORDER BY t.curtidas DESC
LIMIT 5;

-- Consulta 7: Ranking de usuários mais ativos
SELECT 
    u.nome,
    u.email,
    u.pontos_xp,
    u.nivel,
    COUNT(DISTINCT p.tutorial_id) AS tutoriais_concluidos,
    COUNT(DISTINCT ct.tutorial_id) AS tutoriais_curtidos,
    u.data_cadastro
FROM usuarios u
LEFT JOIN progresso_usuarios p ON u.id = p.usuario_id AND p.concluido = 1
LEFT JOIN curtidas_tutoriais ct ON u.id = ct.usuario_id
WHERE u.ativo = 1
GROUP BY u.id, u.nome, u.email, u.pontos_xp, u.nivel, u.data_cadastro
ORDER BY u.pontos_xp DESC, tutoriais_concluidos DESC
LIMIT 10;

-- Consulta 8: Tutoriais de uma categoria específica com detalhes
SELECT 
    t.id,
    t.titulo,
    t.descricao,
    t.dificuldade,
    t.tempo_estimado,
    t.xp_recompensa,
    t.impacto_ambiental,
    COUNT(DISTINCT m.id) AS materiais_necessarios,
    COUNT(DISTINCT pt.id) AS total_passos
FROM tutoriais t
INNER JOIN categorias c ON t.categoria_id = c.id
LEFT JOIN materiais m ON t.id = m.tutorial_id
LEFT JOIN passos_tutorial pt ON t.id = pt.tutorial_id
WHERE c.nome = 'Decoração' AND t.ativo = 1
GROUP BY t.id, t.titulo, t.descricao, t.dificuldade, t.tempo_estimado, 
         t.xp_recompensa, t.impacto_ambiental
ORDER BY t.curtidas DESC;

-- ========================================
-- CONSULTAS COM AGREGAÇÃO E ANÁLISES
-- ========================================

-- Consulta 9: Estatísticas gerais do sistema
SELECT 
    (SELECT COUNT(*) FROM usuarios WHERE ativo = 1) AS total_usuarios,
    (SELECT COUNT(*) FROM tutoriais WHERE ativo = 1) AS total_tutoriais,
    (SELECT COUNT(*) FROM progresso_usuarios WHERE concluido = 1) AS total_conclusoes,
    (SELECT SUM(curtidas) FROM tutoriais) AS total_curtidas,
    (SELECT AVG(avaliacao) FROM progresso_usuarios WHERE avaliacao IS NOT NULL) AS avaliacao_media_geral;

-- Consulta 10: Tutoriais por nível de dificuldade
SELECT 
    dificuldade,
    COUNT(*) AS quantidade,
    AVG(tempo_estimado) AS tempo_medio,
    AVG(curtidas) AS curtidas_medias,
    AVG(xp_recompensa) AS xp_medio
FROM tutoriais
WHERE ativo = 1
GROUP BY dificuldade
ORDER BY 
    CASE dificuldade
        WHEN 'Fácil' THEN 1
        WHEN 'Médio' THEN 2
        WHEN 'Difícil' THEN 3
    END;

-- Consulta 11: Tutoriais com maior taxa de conclusão
SELECT 
    t.titulo,
    c.nome AS categoria,
    t.dificuldade,
    COUNT(DISTINCT p.usuario_id) AS usuarios_iniciaram,
    COUNT(DISTINCT CASE WHEN p.concluido = 1 THEN p.usuario_id END) AS usuarios_concluiram,
    ROUND(
        (COUNT(DISTINCT CASE WHEN p.concluido = 1 THEN p.usuario_id END) * 100.0) / 
        NULLIF(COUNT(DISTINCT p.usuario_id), 0), 
        2
    ) AS taxa_conclusao_percentual
FROM tutoriais t
INNER JOIN categorias c ON t.categoria_id = c.id
LEFT JOIN progresso_usuarios p ON t.id = p.tutorial_id
WHERE t.ativo = 1
GROUP BY t.id, t.titulo, c.nome, t.dificuldade
HAVING usuarios_iniciaram > 0
ORDER BY taxa_conclusao_percentual DESC;

-- Consulta 12: Usuários e seus tutoriais favoritos (mais curtidos)
SELECT 
    u.nome AS usuario,
    GROUP_CONCAT(t.titulo, ' | ') AS tutoriais_curtidos,
    COUNT(ct.tutorial_id) AS total_curtidas
FROM usuarios u
INNER JOIN curtidas_tutoriais ct ON u.id = ct.usuario_id
INNER JOIN tutoriais t ON ct.tutorial_id = t.id
WHERE u.ativo = 1
GROUP BY u.id, u.nome
HAVING total_curtidas >= 3
ORDER BY total_curtidas DESC;

-- Consulta 13: Tempo médio de conclusão por tutorial
SELECT 
    t.titulo,
    t.tempo_estimado AS tempo_estimado_minutos,
    COUNT(p.id) AS conclusoes,
    AVG(
        CAST((JULIANDAY(p.data_conclusao) - JULIANDAY(p.data_inicio)) * 24 * 60 AS INTEGER)
    ) AS tempo_real_medio_minutos,
    t.tempo_estimado - AVG(
        CAST((JULIANDAY(p.data_conclusao) - JULIANDAY(p.data_inicio)) * 24 * 60 AS INTEGER)
    ) AS diferenca_minutos
FROM tutoriais t
INNER JOIN progresso_usuarios p ON t.id = p.tutorial_id
WHERE p.concluido = 1 AND p.data_conclusao IS NOT NULL
GROUP BY t.id, t.titulo, t.tempo_estimado
ORDER BY conclusoes DESC;

-- ========================================
-- CONSULTAS COM SUBCONSULTAS
-- ========================================

-- Consulta 14: Usuários que completaram mais tutoriais que a média
SELECT 
    u.nome,
    u.pontos_xp,
    COUNT(p.tutorial_id) AS tutoriais_concluidos
FROM usuarios u
INNER JOIN progresso_usuarios p ON u.id = p.usuario_id
WHERE p.concluido = 1 AND u.ativo = 1
GROUP BY u.id, u.nome, u.pontos_xp
HAVING COUNT(p.tutorial_id) > (
    SELECT AVG(total_tutoriais)
    FROM (
        SELECT COUNT(tutorial_id) AS total_tutoriais
        FROM progresso_usuarios
        WHERE concluido = 1
        GROUP BY usuario_id
    )
)
ORDER BY tutoriais_concluidos DESC;

-- Consulta 15: Tutoriais que ainda não foram iniciados por nenhum usuário
SELECT 
    t.id,
    t.titulo,
    c.nome AS categoria,
    t.dificuldade,
    t.created_at AS data_criacao
FROM tutoriais t
INNER JOIN categorias c ON t.categoria_id = c.id
WHERE t.id NOT IN (
    SELECT DISTINCT tutorial_id 
    FROM progresso_usuarios
)
AND t.ativo = 1
ORDER BY t.created_at DESC;

-- ========================================
-- CONSULTAS USANDO VIEWS
-- ========================================

-- Consulta 16: Usar view de tutoriais completos
SELECT * FROM vw_tutoriais_completos
WHERE dificuldade = 'Fácil'
ORDER BY curtidas DESC
LIMIT 5;

-- Consulta 17: Usar view de ranking de usuários
SELECT * FROM vw_ranking_usuarios
LIMIT 10;

-- Consulta 18: Usar view de progresso com filtros
SELECT * FROM vw_progresso_usuarios
WHERE usuario_id = 6 AND concluido = 1
ORDER BY data_conclusao DESC;

-- ========================================
-- OPERAÇÕES UPDATE
-- ========================================

-- Update 1: Atualizar último acesso do usuário
UPDATE usuarios 
SET ultimo_acesso = CURRENT_TIMESTAMP
WHERE email = 'maria.silva@email.com';

-- Update 2: Incrementar visualizações de um tutorial
UPDATE tutoriais 
SET visualizacoes = visualizacoes + 1
WHERE id = 1;

-- Update 3: Atualizar nível do usuário baseado nos pontos XP
-- (Regra: cada 100 pontos = 1 nível)
UPDATE usuarios 
SET nivel = (pontos_xp / 100) + 1
WHERE ativo = 1;

-- Update 4: Marcar tutorial como concluído
UPDATE progresso_usuarios 
SET 
    concluido = 1,
    data_conclusao = CURRENT_TIMESTAMP,
    avaliacao = 5,
    comentario = 'Tutorial excelente, muito bem explicado!'
WHERE usuario_id = 2 AND tutorial_id = 3;

-- Update 5: Desativar tutorial (soft delete)
UPDATE tutoriais 
SET ativo = 0
WHERE id = 99; -- Tutorial de exemplo

-- Update 6: Atualizar categoria de um tutorial
UPDATE tutoriais 
SET categoria_id = (SELECT id FROM categorias WHERE nome = 'Organização')
WHERE id = 4;

-- ========================================
-- OPERAÇÕES DELETE
-- ========================================

-- Delete 1: Remover curtida de um usuário
DELETE FROM curtidas_tutoriais
WHERE usuario_id = 1 AND tutorial_id = 8;

-- Delete 2: Remover progresso não concluído antigo (mais de 6 meses)
DELETE FROM progresso_usuarios
WHERE concluido = 0 
  AND data_inicio < DATE('now', '-6 months');

-- Delete 3: Remover usuário inativo (CASCADE remove progresso e curtidas)
-- ATENÇÃO: Esta operação remove em cascata todos os dados relacionados
DELETE FROM usuarios
WHERE ativo = 0 AND ultimo_acesso < DATE('now', '-1 year');

-- Delete 4: Remover estatística ambiental desatualizada
DELETE FROM estatisticas_ambientais
WHERE ano_referencia < 2020;

-- Delete 5: Limpar materiais órfãos (sem tutorial associado)
-- Nota: Normalmente não ocorre devido ao ON DELETE CASCADE
DELETE FROM materiais
WHERE tutorial_id NOT IN (SELECT id FROM tutoriais);

-- ========================================
-- CONSULTAS AVANÇADAS PARA RELATÓRIOS
-- ========================================

-- Consulta 19: Relatório mensal de atividades
SELECT 
    STRFTIME('%Y-%m', p.data_conclusao) AS mes,
    COUNT(DISTINCT p.usuario_id) AS usuarios_ativos,
    COUNT(p.id) AS tutoriais_concluidos,
    SUM(t.xp_recompensa) AS total_xp_distribuido,
    AVG(p.avaliacao) AS avaliacao_media
FROM progresso_usuarios p
INNER JOIN tutoriais t ON p.tutorial_id = t.id
WHERE p.concluido = 1 
  AND p.data_conclusao >= DATE('now', '-6 months')
GROUP BY STRFTIME('%Y-%m', p.data_conclusao)
ORDER BY mes DESC;

-- Consulta 20: Impacto ambiental total do sistema
SELECT 
    COUNT(DISTINCT p.usuario_id) AS usuarios_participantes,
    COUNT(p.id) AS total_conclusoes,
    'Estimativa: ' || (COUNT(p.id) * 2) || ' kg' AS residuos_reutilizados_estimado,
    'Aproximadamente ' || (COUNT(p.id) * 500) || ' sacolas plásticas' AS sacolas_economizadas_estimado
FROM progresso_usuarios p
WHERE p.concluido = 1;

-- ========================================
-- CONSULTAS DE VERIFICAÇÃO DE INTEGRIDADE
-- ========================================

-- Consulta 21: Verificar tutoriais sem materiais
SELECT 
    t.id,
    t.titulo,
    COUNT(m.id) AS total_materiais
FROM tutoriais t
LEFT JOIN materiais m ON t.id = m.tutorial_id
WHERE t.ativo = 1
GROUP BY t.id, t.titulo
HAVING total_materiais = 0;

-- Consulta 22: Verificar tutoriais sem passos
SELECT 
    t.id,
    t.titulo,
    COUNT(pt.id) AS total_passos
FROM tutoriais t
LEFT JOIN passos_tutorial pt ON t.id = pt.tutorial_id
WHERE t.ativo = 1
GROUP BY t.id, t.titulo
HAVING total_passos = 0;

-- Consulta 23: Verificar inconsistências de pontos XP
SELECT 
    u.id,
    u.nome,
    u.pontos_xp AS xp_registrado,
    COALESCE(SUM(t.xp_recompensa), 0) AS xp_calculado,
    u.pontos_xp - COALESCE(SUM(t.xp_recompensa), 0) AS diferenca
FROM usuarios u
LEFT JOIN progresso_usuarios p ON u.id = p.usuario_id AND p.concluido = 1
LEFT JOIN tutoriais t ON p.tutorial_id = t.id
WHERE u.ativo = 1
GROUP BY u.id, u.nome, u.pontos_xp
HAVING ABS(diferenca) > 0
ORDER BY ABS(diferenca) DESC;

-- ========================================
-- FIM DAS CONSULTAS
-- ========================================