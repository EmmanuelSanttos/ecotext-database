-- ========================================
-- ECOTEXT DATABASE SCHEMA - SQLite
-- Sistema Web Educativo para Reutilização de Resíduos Têxteis
-- Desenvolvido por: Aldo Emanuel dos Santos
-- UFMS - Projeto Integrador de Tecnologia da Informação II - Módulo 3
-- ========================================

-- Habilitar chaves estrangeiras no SQLite
PRAGMA foreign_keys = ON;

-- ========================================
-- TABELA: categorias
-- Descrição: Armazena as categorias dos tutoriais (Bolsas, Decoração, Organização, Vestuário)
-- ========================================
CREATE TABLE IF NOT EXISTS categorias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    descricao TEXT,
    icone VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- TABELA: usuarios
-- Descrição: Armazena dados dos usuários do sistema EcoText
-- ========================================
CREATE TABLE IF NOT EXISTS usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    pontos_xp INTEGER DEFAULT 0,
    nivel INTEGER DEFAULT 1,
    avatar VARCHAR(255),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    ultimo_acesso DATETIME,
    ativo BOOLEAN DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Constraints
    CHECK (pontos_xp >= 0),
    CHECK (nivel >= 1)
);

-- ========================================
-- TABELA: tutoriais
-- Descrição: Armazena os tutoriais de reutilização de resíduos têxteis
-- ========================================
CREATE TABLE IF NOT EXISTS tutoriais (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT NOT NULL,
    categoria_id INTEGER NOT NULL,
    dificuldade VARCHAR(20) NOT NULL,
    tempo_estimado INTEGER NOT NULL, -- em minutos
    xp_recompensa INTEGER NOT NULL,
    curtidas INTEGER DEFAULT 0,
    visualizacoes INTEGER DEFAULT 0,
    impacto_ambiental TEXT,
    imagem_url VARCHAR(255),
    ativo BOOLEAN DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Constraints
    CHECK (dificuldade IN ('Fácil', 'Médio', 'Difícil')),
    CHECK (tempo_estimado > 0),
    CHECK (xp_recompensa > 0),
    CHECK (curtidas >= 0),
    CHECK (visualizacoes >= 0),
    
    -- Foreign Keys
    FOREIGN KEY (categoria_id) REFERENCES categorias(id) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- ========================================
-- TABELA: materiais
-- Descrição: Armazena os materiais necessários para cada tutorial
-- ========================================
CREATE TABLE IF NOT EXISTS materiais (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tutorial_id INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    quantidade VARCHAR(50),
    unidade VARCHAR(20),
    observacao TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Keys
    FOREIGN KEY (tutorial_id) REFERENCES tutoriais(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

-- ========================================
-- TABELA: passos_tutorial
-- Descrição: Armazena o passo a passo detalhado de cada tutorial
-- ========================================
CREATE TABLE IF NOT EXISTS passos_tutorial (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tutorial_id INTEGER NOT NULL,
    numero_passo INTEGER NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT NOT NULL,
    dica TEXT,
    imagem_url VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Constraints
    CHECK (numero_passo > 0),
    UNIQUE (tutorial_id, numero_passo),
    
    -- Foreign Keys
    FOREIGN KEY (tutorial_id) REFERENCES tutoriais(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

-- ========================================
-- TABELA: progresso_usuarios
-- Descrição: Registra o progresso dos usuários nos tutoriais
-- ========================================
CREATE TABLE IF NOT EXISTS progresso_usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER NOT NULL,
    tutorial_id INTEGER NOT NULL,
    concluido BOOLEAN DEFAULT 0,
    data_inicio DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_conclusao DATETIME,
    avaliacao INTEGER,
    comentario TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Constraints
    CHECK (avaliacao IS NULL OR (avaliacao >= 1 AND avaliacao <= 5)),
    UNIQUE (usuario_id, tutorial_id),
    
    -- Foreign Keys
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    FOREIGN KEY (tutorial_id) REFERENCES tutoriais(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

-- ========================================
-- TABELA: curtidas_tutoriais
-- Descrição: Registra as curtidas dos usuários em tutoriais
-- ========================================
CREATE TABLE IF NOT EXISTS curtidas_tutoriais (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER NOT NULL,
    tutorial_id INTEGER NOT NULL,
    data_curtida DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- Constraints
    UNIQUE (usuario_id, tutorial_id),
    
    -- Foreign Keys
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    FOREIGN KEY (tutorial_id) REFERENCES tutoriais(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

-- ========================================
-- TABELA: estatisticas_ambientais
-- Descrição: Armazena estatísticas sobre impacto ambiental da indústria têxtil
-- ========================================
CREATE TABLE IF NOT EXISTS estatisticas_ambientais (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo VARCHAR(150) NOT NULL,
    valor VARCHAR(100) NOT NULL,
    unidade VARCHAR(50),
    descricao TEXT,
    fonte VARCHAR(255),
    ano_referencia INTEGER,
    categoria VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- ÍNDICES PARA OTIMIZAÇÃO DE CONSULTAS
-- ========================================

-- Índices para melhorar performance de JOINs
CREATE INDEX idx_tutoriais_categoria ON tutoriais(categoria_id);
CREATE INDEX idx_materiais_tutorial ON materiais(tutorial_id);
CREATE INDEX idx_passos_tutorial ON passos_tutorial(tutorial_id);
CREATE INDEX idx_progresso_usuario ON progresso_usuarios(usuario_id);
CREATE INDEX idx_progresso_tutorial ON progresso_usuarios(tutorial_id);
CREATE INDEX idx_curtidas_usuario ON curtidas_tutoriais(usuario_id);
CREATE INDEX idx_curtidas_tutorial ON curtidas_tutoriais(tutorial_id);

-- Índices para buscas e filtros
CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_tutoriais_dificuldade ON tutoriais(dificuldade);
CREATE INDEX idx_tutoriais_titulo ON tutoriais(titulo);
CREATE INDEX idx_progresso_concluido ON progresso_usuarios(concluido);

-- ========================================
-- TRIGGERS PARA MANUTENÇÃO AUTOMÁTICA
-- ========================================

-- Trigger: Atualizar campo updated_at automaticamente
CREATE TRIGGER update_usuarios_timestamp 
AFTER UPDATE ON usuarios
BEGIN
    UPDATE usuarios SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
END;

CREATE TRIGGER update_tutoriais_timestamp 
AFTER UPDATE ON tutoriais
BEGIN
    UPDATE tutoriais SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
END;

CREATE TRIGGER update_categorias_timestamp 
AFTER UPDATE ON categorias
BEGIN
    UPDATE categorias SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
END;

CREATE TRIGGER update_progresso_timestamp 
AFTER UPDATE ON progresso_usuarios
BEGIN
    UPDATE progresso_usuarios SET updated_at = CURRENT_TIMESTAMP WHERE id = NEW.id;
END;

-- Trigger: Atualizar pontos XP do usuário quando concluir tutorial
CREATE TRIGGER atualizar_xp_usuario 
AFTER UPDATE OF concluido ON progresso_usuarios
WHEN NEW.concluido = 1 AND OLD.concluido = 0
BEGIN
    UPDATE usuarios 
    SET pontos_xp = pontos_xp + (
        SELECT xp_recompensa FROM tutoriais WHERE id = NEW.tutorial_id
    )
    WHERE id = NEW.usuario_id;
END;

-- Trigger: Incrementar contador de curtidas no tutorial
CREATE TRIGGER incrementar_curtidas 
AFTER INSERT ON curtidas_tutoriais
BEGIN
    UPDATE tutoriais 
    SET curtidas = curtidas + 1 
    WHERE id = NEW.tutorial_id;
END;

-- Trigger: Decrementar contador de curtidas no tutorial
CREATE TRIGGER decrementar_curtidas 
AFTER DELETE ON curtidas_tutoriais
BEGIN
    UPDATE tutoriais 
    SET curtidas = curtidas - 1 
    WHERE id = OLD.tutorial_id;
END;

-- ========================================
-- VIEWS PARA CONSULTAS FREQUENTES
-- ========================================

-- View: Tutoriais com informações completas
CREATE VIEW vw_tutoriais_completos AS
SELECT 
    t.id,
    t.titulo,
    t.descricao,
    c.nome AS categoria,
    t.dificuldade,
    t.tempo_estimado,
    t.xp_recompensa,
    t.curtidas,
    t.visualizacoes,
    t.impacto_ambiental,
    COUNT(DISTINCT m.id) AS total_materiais,
    COUNT(DISTINCT p.id) AS total_passos
FROM tutoriais t
JOIN categorias c ON t.categoria_id = c.id
LEFT JOIN materiais m ON t.id = m.tutorial_id
LEFT JOIN passos_tutorial p ON t.id = p.tutorial_id
WHERE t.ativo = 1
GROUP BY t.id;

-- View: Progresso dos usuários com detalhes
CREATE VIEW vw_progresso_usuarios AS
SELECT 
    u.id AS usuario_id,
    u.nome AS usuario_nome,
    u.pontos_xp,
    u.nivel,
    t.id AS tutorial_id,
    t.titulo AS tutorial_titulo,
    c.nome AS categoria,
    t.dificuldade,
    t.xp_recompensa,
    p.concluido,
    p.data_inicio,
    p.data_conclusao,
    p.avaliacao
FROM progresso_usuarios p
JOIN usuarios u ON p.usuario_id = u.id
JOIN tutoriais t ON p.tutorial_id = t.id
JOIN categorias c ON t.categoria_id = c.id;

-- View: Ranking de usuários por XP
CREATE VIEW vw_ranking_usuarios AS
SELECT 
    u.id,
    u.nome,
    u.email,
    u.pontos_xp,
    u.nivel,
    COUNT(DISTINCT p.tutorial_id) AS tutoriais_concluidos,
    RANK() OVER (ORDER BY u.pontos_xp DESC) AS posicao_ranking
FROM usuarios u
LEFT JOIN progresso_usuarios p ON u.id = p.usuario_id AND p.concluido = 1
WHERE u.ativo = 1
GROUP BY u.id
ORDER BY u.pontos_xp DESC;

-- ========================================
-- FIM DO SCHEMA
-- ========================================