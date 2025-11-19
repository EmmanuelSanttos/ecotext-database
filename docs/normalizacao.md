# Processo de Normalização - Banco de Dados EcoText

**Projeto:** Sistema de Banco de Dados EcoText  
**Autor:** Aldo Emanuel dos Santos  
**Disciplina:** Projeto Integrador de Tecnologia da Informação II - Módulo 3  
**Data:** Novembro 2025

---

## Sumário

1. [Introdução](#introdução)
2. [Conceitos de Normalização](#conceitos-de-normalização)
3. [Estrutura Inicial Não Normalizada](#estrutura-inicial-não-normalizada)
4. [Aplicação da Primeira Forma Normal (1FN)](#aplicação-da-primeira-forma-normal-1fn)
5. [Aplicação da Segunda Forma Normal (2FN)](#aplicação-da-segunda-forma-normal-2fn)
6. [Aplicação da Terceira Forma Normal (3FN)](#aplicação-da-terceira-forma-normal-3fn)
7. [Resultado Final](#resultado-final)
8. [Benefícios Alcançados](#benefícios-alcançados)

---

## Introdução

Este documento detalha o processo sistemático de normalização aplicado ao banco de dados do sistema EcoText, transformando uma estrutura hipotética não normalizada em um modelo relacional otimizado que atende aos requisitos da **Terceira Forma Normal (3FN)**.

A normalização é essencial para:
- Eliminar redundâncias de dados
- Prevenir anomalias de inserção, atualização e deleção
- Garantir integridade e consistência
- Facilitar manutenção e evolução do sistema

---

## Conceitos de Normalização

### Formas Normais

**Primeira Forma Normal (1FN):**
- Todos os atributos devem conter valores atômicos (indivisíveis)
- Não pode haver grupos repetitivos ou arrays
- Deve existir chave primária definida

**Segunda Forma Normal (2FN):**
- Deve estar na 1FN
- Todos os atributos não-chave devem depender funcionalmente da chave primária completa
- Não pode haver dependências parciais (aplica-se a tabelas com chaves compostas)

**Terceira Forma Normal (3FN):**
- Deve estar na 2FN
- Não pode haver dependências transitivas
- Atributos não-chave não podem depender de outros atributos não-chave

### Dependências Funcionais

**Notação:** A → B (A determina B)

- **Dependência Total:** X → Y, onde Y depende de toda a chave X
- **Dependência Parcial:** X,Z → Y, mas X → Y (Y depende apenas de parte da chave)
- **Dependência Transitiva:** X → Y → Z (Z depende de X através de Y)

---

## Estrutura Inicial Não Normalizada

### Cenário Hipotético

Imagine que inicialmente planejamos armazenar todos os dados do sistema EcoText em poucas tabelas não normalizadas:

```
TUTORIAL_COMPLETO
┌─────┬──────────────┬─────────────┬──────────────┬───────────────┬────────────┬──────────┬──────────┐
│ id  │ titulo       │ categoria   │ cat_descr    │ materiais     │ passo1     │ passo2   │ passo3   │
├─────┼──────────────┼─────────────┼──────────────┼───────────────┼────────────┼──────────┼──────────┤
│ 1   │ Ecobag       │ Bolsas      │ Bolsas e Ace │ camiseta,     │ Preparar   │ Cortar   │ Costurar │
│     │              │             │              │ tesoura,linha │ camiseta   │ mangas   │ fundo    │
├─────┼──────────────┼─────────────┼──────────────┼───────────────┼────────────┼──────────┼──────────┤
│ 2   │ Almofada     │ Decoração   │ Itens dec... │ retalhos,     │ Cortar     │ Costurar │ Encher   │
│     │              │             │              │ linha,fibra   │ retalhos   │ tiras    │ almofada │
└─────┴──────────────┴─────────────┴──────────────┴───────────────┴────────────┴──────────┴──────────┘
```

```
USUARIO_TUTORIAL
┌────────────┬──────────────┬────────┬─────────────┬────────────────┬──────────────┬──────────────┐
│ usuario_id │ usuario_nome │ email  │ tutorial_id │ tutorial_nome  │ concluido    │ data         │
├────────────┼──────────────┼────────┼─────────────┼────────────────┼──────────────┼──────────────┤
│ 1          │ Maria Silva  │ m@e.br │ 1           │ Ecobag         │ 1            │ 2025-11-01   │
├────────────┼──────────────┼────────┼─────────────┼────────────────┼──────────────┼──────────────┤
│ 1          │ Maria Silva  │ m@e.br │ 2           │ Almofada       │ 1            │ 2025-11-05   │
├────────────┼──────────────┼────────┼─────────────┼────────────────┼──────────────┼──────────────┤
│ 2          │ João Pedro   │ j@e.br │ 1           │ Ecobag         │ 1            │ 2025-11-10   │
└────────────┴──────────────┴────────┴─────────────┴────────────────┴──────────────┴──────────────┘
```

### Problemas Identificados

**Tabela TUTORIAL_COMPLETO:**
- ❌ **Atomicidade violada:** `materiais` contém lista de valores separados por vírgula
- ❌ **Grupos repetitivos:** `passo1`, `passo2`, `passo3` (e se tiver 10 passos?)
- ❌ **Dependência transitiva:** `cat_descr` depende de `categoria`, não de `id`
- ❌ **Redundância:** descrição da categoria repetida para cada tutorial da mesma categoria
- ❌ **Limite fixo:** número máximo de passos pré-definido
- ❌ **Dificuldade de consulta:** buscar materiais específicos requer parsing de string

**Tabela USUARIO_TUTORIAL:**
- ❌ **Dependência parcial:** `usuario_nome` e `email` dependem apenas de `usuario_id`
- ❌ **Dependência parcial:** `tutorial_nome` depende apenas de `tutorial_id`
- ❌ **Redundância:** dados do usuário repetidos para cada tutorial que ele fez
- ❌ **Redundância:** nome do tutorial repetido para cada usuário que o fez
- ❌ **Anomalias:** alterar email do usuário requer UPDATE em múltiplas linhas

---

## Aplicação da Primeira Forma Normal (1FN)

### Objetivo

Eliminar valores não atômicos e grupos repetitivos, garantindo que cada célula contenha apenas um valor único.

### Transformações Realizadas

#### 1. Separar Materiais em Tabela Própria

**Antes:**
```
TUTORIAL_COMPLETO
┌────┬──────────┬─────────────────────┐
│ id │ titulo   │ materiais           │
├────┼──────────┼─────────────────────┤
│ 1  │ Ecobag   │ camiseta,tesoura,.. │
└────┴──────────┴─────────────────────┘
```

**Depois:**
```
TUTORIAL                      MATERIAL
┌────┬──────────┐            ┌────┬─────────────┬──────────┐
│ id │ titulo   │            │ id │ tutorial_id │ nome     │
├────┼──────────┤            ├────┼─────────────┼──────────┤
│ 1  │ Ecobag   │            │ 1  │ 1           │ Camiseta │
└────┴──────────┘            │ 2  │ 1           │ Tesoura  │
                              │ 3  │ 1           │ Linha    │
                              └────┴─────────────┴──────────┘
```

✅ **Benefício:** Cada material agora é um registro atômico independente

#### 2. Separar Passos em Tabela Própria

**Antes:**
```
TUTORIAL_COMPLETO
┌────┬──────────┬────────────┬──────────┬──────────┐
│ id │ titulo   │ passo1     │ passo2   │ passo3   │
├────┼──────────┼────────────┼──────────┼──────────┤
│ 1  │ Ecobag   │ Preparar.. │ Cortar.. │ Costurar │
└────┴──────────┴────────────┴──────────┴──────────┘
```

**Depois:**
```
TUTORIAL                      PASSO_TUTORIAL
┌────┬──────────┐            ┌────┬─────────────┬────────┬────────────┐
│ id │ titulo   │            │ id │ tutorial_id │ numero │ descricao  │
├────┼──────────┤            ├────┼─────────────┼────────┼────────────┤
│ 1  │ Ecobag   │            │ 1  │ 1           │ 1      │ Preparar.. │
└────┴──────────┘            │ 2  │ 1           │ 2      │ Cortar..   │
                              │ 3  │ 1           │ 3      │ Costurar   │
                              └────┴─────────────┴────────┴────────────┘
```

✅ **Benefício:** Número ilimitado de passos, cada um como registro independente

#### 3. Definir Chaves Primárias

Todas as tabelas agora possuem chave primária `id` auto-incrementada:

```sql
CREATE TABLE tutorial (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo VARCHAR(150) NOT NULL
);

CREATE TABLE material (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tutorial_id INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    FOREIGN KEY (tutorial_id) REFERENCES tutorial(id)
);

CREATE TABLE passo_tutorial (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tutorial_id INTEGER NOT NULL,
    numero_passo INTEGER NOT NULL,
    descricao TEXT NOT NULL,
    FOREIGN KEY (tutorial_id) REFERENCES tutorial(id)
);
```

### Resultado 1FN

```
┌──────────────────────────────────────────────────────────┐
│                  ESTRUTURA NA 1FN                        │
├──────────────────────────────────────────────────────────┤
│                                                          │
│  TUTORIAL                MATERIAL                        │
│  ┌────────────┐          ┌────────────────┐            │
│  │ PK: id     │ 1     N  │ PK: id         │            │
│  │ titulo     ├──────────┤ FK: tutorial_id│            │
│  │ categoria  │          │ nome           │            │
│  └────────────┘          └────────────────┘            │
│                                                          │
│                          PASSO_TUTORIAL                  │
│                          ┌────────────────┐            │
│                       N  │ PK: id         │            │
│                      ────┤ FK: tutorial_id│            │
│                          │ numero_passo   │            │
│                          │ descricao      │            │
│                          └────────────────┘            │
└──────────────────────────────────────────────────────────┘
```

✅ **1FN Satisfeita:**
- ✓ Valores atômicos em todas as colunas
- ✓ Sem grupos repetitivos
- ✓ Chaves primárias definidas
- ✓ Relações 1:N estabelecidas com FKs

---

## Aplicação da Segunda Forma Normal (2FN)

### Objetivo

Eliminar dependências parciais, garantindo que todos os atributos não-chave dependam da chave primária completa.

### Análise de Dependências na Tabela USUARIO_TUTORIAL

**Estrutura Original (ainda em 1FN):**

```
USUARIO_TUTORIAL
┌────────────┬──────────────┬────────┬─────────────┬────────────────┬──────────┐
│ usuario_id │ usuario_nome │ email  │ tutorial_id │ tutorial_nome  │ concluido│
│ (PK1)      │              │        │ (PK2)       │                │          │
└────────────┴──────────────┴────────┴─────────────┴────────────────┴──────────┘
Chave Primária Composta: (usuario_id, tutorial_id)
```

**Análise de Dependências Funcionais:**

1. `(usuario_id, tutorial_id)` → `concluido` ✅ **Dependência total**
2. `(usuario_id, tutorial_id)` → `data_conclusao` ✅ **Dependência total**
3. `usuario_id` → `usuario_nome` ❌ **Dependência parcial!**
4. `usuario_id` → `email` ❌ **Dependência parcial!**
5. `tutorial_id` → `tutorial_nome` ❌ **Dependência parcial!**

**Problemas:**
- `usuario_nome` e `email` dependem apenas de `usuario_id`, não da chave completa
- `tutorial_nome` depende apenas de `tutorial_id`, não da chave completa
- Redundância: dados repetidos desnecessariamente

### Transformações Realizadas

#### 1. Criar Tabela USUARIO

Extrair atributos que dependem apenas de `usuario_id`:

```sql
CREATE TABLE usuario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    pontos_xp INTEGER DEFAULT 0,
    CHECK (pontos_xp >= 0)
);
```

#### 2. Criar Tabela TUTORIAL (já existia, mas reforçar)

Garantir que `tutorial_nome` (titulo) está na tabela correta:

```sql
CREATE TABLE tutorial (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo VARCHAR(150) NOT NULL,
    categoria_id INTEGER NOT NULL
);
```

#### 3. Limpar Tabela PROGRESSO_USUARIO

Manter apenas atributos que dependem da chave composta completa:

```sql
CREATE TABLE progresso_usuario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER NOT NULL,
    tutorial_id INTEGER NOT NULL,
    concluido BOOLEAN DEFAULT 0,
    data_inicio DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_conclusao DATETIME,
    avaliacao INTEGER,
    UNIQUE (usuario_id, tutorial_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (tutorial_id) REFERENCES tutorial(id)
);
```

### Resultado 2FN

**Antes (com dependências parciais):**

```
USUARIO_TUTORIAL (usuario_id, tutorial_id, usuario_nome, email, tutorial_nome, concluido)
                   └─────PK─────┘          └───────parcial──────┘└──parcial─┘└──total──┘
```

**Depois (2FN - sem dependências parciais):**

```
USUARIO (id, nome, email, pontos_xp)
         └PK┘└────────total────────┘

TUTORIAL (id, titulo, categoria_id)
          └PK┘└────────total──────┘

PROGRESSO_USUARIO (id, usuario_id, tutorial_id, concluido, data_conclusao)
                   └PK┘└──────────────total──────────────────────────────┘
                   Chave única: (usuario_id, tutorial_id)
```

### Diagrama 2FN

```
┌─────────────┐
│   USUARIO   │
├─────────────┤
│ PK: id      │
│    nome     │
│    email    │
│    pontos_xp│
└──────┬──────┘
       │ 1
       │
       │ N
┌──────┴──────────────┐
│ PROGRESSO_USUARIO   │
├─────────────────────┤        ┌──────────────┐
│ PK: id              │     N  │   TUTORIAL   │
│ FK: usuario_id      ├────────┤              │
│ FK: tutorial_id     │     1  │ PK: id       │
│    concluido        │        │    titulo    │
│    data_conclusao   │        │    categoria │
└─────────────────────┘        └──────────────┘
```

✅ **2FN Satisfeita:**
- ✓ Está na 1FN
- ✓ Eliminadas todas as dependências parciais
- ✓ Cada atributo não-chave depende da chave primária completa
- ✓ Redução significativa de redundância

---

## Aplicação da Terceira Forma Normal (3FN)

### Objetivo

Eliminar dependências transitivas, garantindo que atributos não-chave não dependam de outros atributos não-chave.

### Análise de Dependências na Tabela TUTORIAL

**Estrutura em 2FN:**

```
TUTORIAL
┌────┬──────────────┬───────────┬─────────────────┐
│ id │ titulo       │ categoria │ categoria_descr │
│(PK)│              │           │                 │
└────┴──────────────┴───────────┴─────────────────┘
```

**Análise de Dependências Funcionais:**

1. `id` → `titulo` ✅ **Dependência direta**
2. `id` → `categoria` ✅ **Dependência direta**
3. `id` → `categoria_descr` ❌ **Dependência transitiva!**
   - `id` → `categoria` → `categoria_descr`
   - `categoria_descr` depende de `categoria`, não diretamente de `id`

**Problemas:**
- Se alterar nome/descrição de uma categoria, precisa UPDATE em todos os tutoriais
- Redundância: descrição repetida para cada tutorial da mesma categoria
- Anomalia de inserção: não pode adicionar categoria sem ter tutorial

### Transformações Realizadas

#### 1. Criar Tabela CATEGORIA

Extrair atributos que dependem de `categoria`:

```sql
CREATE TABLE categoria (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE,
    descricao TEXT,
    icone VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

#### 2. Modificar Tabela TUTORIAL

Manter apenas FK para categoria:

```sql
CREATE TABLE tutorial (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo VARCHAR(150) NOT NULL,
    descricao TEXT NOT NULL,
    categoria_id INTEGER NOT NULL,  -- FK apenas
    dificuldade VARCHAR(20) NOT NULL,
    tempo_estimado INTEGER NOT NULL,
    xp_recompensa INTEGER NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categoria(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CHECK (dificuldade IN ('Fácil', 'Médio', 'Difícil'))
);
```

### Resultado 3FN

**Antes (com dependência transitiva):**

```
TUTORIAL (id, titulo, categoria, categoria_descr)
          └PK┘└──────direto─────┘└───transitivo──┘
                                    (via categoria)
```

**Depois (3FN - sem dependências transitivas):**

```
CATEGORIA (id, nome, descricao)
           └PK┘└────total─────┘

TUTORIAL (id, titulo, categoria_id)
          └PK┘└──────total────────┘
```

### Diagrama 3FN

```
┌──────────────┐
│  CATEGORIA   │
├──────────────┤
│ PK: id       │
│    nome      │
│    descricao │
│    icone     │
└──────┬───────┘
       │ 1
       │
       │ N
┌──────┴───────────┐
│    TUTORIAL      │
├──────────────────┤
│ PK: id           │
│    titulo        │
│ FK: categoria_id │
│    dificuldade   │
│    tempo_estimado│
│    xp_recompensa │
└──────────────────┘
```

✅ **3FN Satisfeita:**
- ✓ Está na 2FN
- ✓ Eliminadas todas as dependências transitivas
- ✓ Atributos não-chave dependem apenas da chave primária
- ✓ Máxima redução de redundância mantendo queries eficientes

---

## Resultado Final

### Estrutura Completa Normalizada (3FN)

```
┌─────────────┐         ┌──────────────┐
│  CATEGORIA  │ 1    N  │   TUTORIAL   │
├─────────────┤─────────┤──────────────┤
│ PK: id      │         │ PK: id       │
│    nome     │         │    titulo    │
│    descricao│         │ FK: categoria│
└─────────────┘         └──────┬───────┘
                               │
                      ┌────────┴────────┐
                      │ 1               │ 1
                      │ N               │ N
               ┌──────┴───────┐  ┌─────┴──────────┐
               │   MATERIAL   │  │ PASSO_TUTORIAL │
               ├──────────────┤  ├────────────────┤
               │ PK: id       │  │ PK: id         │
               │ FK: tutorial │  │ FK: tutorial   │
               │    nome      │  │    numero      │
               │    quantidade│  │    descricao   │
               └──────────────┘  └────────────────┘

┌─────────────┐
│   USUARIO   │
├─────────────┤         ┌──────────────────┐
│ PK: id      │ 1    N  │ PROGRESSO_USUARIO│
│    nome     ├─────────┤──────────────────┤    N    ┌──────────────┐
│    email    │         │ PK: id           ├─────────┤   TUTORIAL   │
│    pontos_xp│         │ FK: usuario_id   │    1    └──────────────┘
│    nivel    │         │ FK: tutorial_id  │
└──────┬──────┘         │    concluido     │
       │ 1              │    data_conclusao│
       │ N              │    avaliacao     │
       │                └──────────────────┘
┌──────┴────────────┐
│ CURTIDA_TUTORIAL  │         ┌──────────────┐
├───────────────────┤    N    │   TUTORIAL   │
│ PK: id            ├─────────┤              │
│ FK: usuario_id    │    1    └──────────────┘
│ FK: tutorial_id   │
│    data_curtida   │
└───────────────────┘

┌──────────────────────┐
│ ESTATISTICA_AMBIENTAL│
├──────────────────────┤
│ PK: id               │
│    titulo            │
│    valor             │
│    descricao         │
│    fonte             │
│    ano_referencia    │
└──────────────────────┘
```

### Total de Tabelas: 8

1. **CATEGORIA** - Categorias de tutoriais
2. **USUARIO** - Usuários do sistema
3. **TUTORIAL** - Tutoriais de reutilização
4. **MATERIAL** - Materiais necessários
5. **PASSO_TUTORIAL** - Passos detalhados
6. **PROGRESSO_USUARIO** - Progresso individual
7. **CURTIDA_TUTORIAL** - Sistema de curtidas
8. **ESTATISTICA_AMBIENTAL** - Dados ambientais

---

## Benefícios Alcançados

### 1. Eliminação de Redundâncias

**Antes (não normalizado):**
- Descrição de categoria repetida em cada tutorial: 10 tutoriais × 100 bytes = 1000 bytes
- Nome de usuário repetido em cada progresso: 20 registros × 50 bytes = 1000 bytes
- **Total desperdiçado:** ~2 KB (exemplo simplificado)

**Depois (3FN):**
- Descrição de categoria: 1 × 100 bytes = 100 bytes
- Nome de usuário: 1 × 50 bytes = 50 bytes
- **Economia:** ~85% de espaço

### 2. Prevenção de Anomalias

#### Anomalia de Atualização
**Antes:** Alterar email de usuário requer UPDATE em 20 registros de progresso  
**Depois:** UPDATE em apenas 1 registro na tabela usuario

#### Anomalia de Inserção
**Antes:** Não pode cadastrar categoria sem ter tutorial  
**Depois:** Categorias existem independentemente de tutoriais

#### Anomalia de Deleção
**Antes:** Deletar último tutorial de uma categoria perde informações da categoria  
**Depois:** Categoria permanece intacta, relacionamento via FK

### 3. Integridade Garantida

```sql
-- Foreign Keys garantem referências válidas
FOREIGN KEY (categoria_id) REFERENCES categoria(id)
    ON DELETE RESTRICT  -- Não pode deletar categoria com tutoriais
    ON UPDATE CASCADE   -- Atualiza automaticamente se id mudar

-- Unique constraints evitam duplicatas
UNIQUE (usuario_id, tutorial_id)  -- Usuário não pode ter progresso duplicado

-- Check constraints validam domínios
CHECK (dificuldade IN ('Fácil', 'Médio', 'Difícil'))
CHECK (pontos_xp >= 0)
```

### 4. Facilidade de Manutenção

**Adicionar novo campo à categoria:**
- **Antes:** ALTER TABLE em múltiplos locais + migração de dados
- **Depois:** ALTER TABLE apenas em categoria

**Mudar lógica de cálculo de XP:**
- **Antes:** Buscar e recalcular em registros espalhados
- **Depois:** Lógica centralizada em tabela usuario + trigger

### 5. Consultas Mais Eficientes

**Query Otimizada (com normalização):**
```sql
SELECT 
    u.nome,
    t.titulo,
    c.nome AS categoria,
    p.concluido
FROM progresso_usuario p
JOIN usuario u ON p.usuario_id = u.id
JOIN tutorial t ON p.tutorial_id = t.id
JOIN categoria c ON t.categoria_id = c.id
WHERE u.id = 1;
```

**Benefícios:**
- Índices em FKs tornam JOINs rápidos (O(log n))
- Menos dados transferidos (sem redundância)
- Cache mais eficiente (dados não repetidos)

### 6. Escalabilidade

**Estrutura Não Normalizada:**
- Limite fixo de passos (passo1, passo2, ..., passo10)
- Dificulta adição de novos atributos
- Queries complexas com múltiplas condições

**Estrutura Normalizada (3FN):**
- ✅ Número ilimitado de passos, materiais, etc.
- ✅ Fácil adicionar novos atributos em tabelas específicas
- ✅ Queries simples e padronizadas

---

## Conclusão

O processo de normalização transformou uma estrutura inicialmente problemática em um modelo relacional robusto que:

✅ **Atende à 3FN** - Eliminando redundâncias e dependências problemáticas  
✅ **Garante Integridade** - Através de constraints e foreign keys  
✅ **Facilita Manutenção** - Estrutura modular e organizada  
✅ **Otimiza Performance** - Com índices estratégicos  
✅ **Permite Escalabilidade** - Estrutura flexível e extensível

A normalização é fundamental para qualidade estrutural de bancos de dados, garantindo que o sistema EcoText possa evoluir de forma sustentável e confiável.

---

**Documento elaborado por:** Aldo Emanuel dos Santos  
**UFMS - Projeto Integrador de Tecnologia da Informação II - Módulo 3**  
**Novembro 2025**