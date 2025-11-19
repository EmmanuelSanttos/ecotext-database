# 🌱 EcoText Database

## Sistema de Banco de Dados para Plataforma Educativa de Reutilização de Resíduos Têxteis

![SQLite](https://img.shields.io/badge/SQLite-3.40+-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Active-success?style=for-the-badge)

---

## 📋 Sobre o Projeto

Este repositório contém a implementação completa do banco de dados SQLite para o sistema **EcoText**, desenvolvido como parte do **Projeto Integrador em Tecnologia da Informação II - Módulo 3** da **Universidade Federal de Mato Grosso do Sul (UFMS)**.

O EcoText é uma plataforma web educativa que visa conscientizar a população sobre os impactos ambientais do descarte inadequado de resíduos têxteis e capacitar usuários através de tutoriais práticos de reutilização criativa.

### 🎯 Objetivos do Banco de Dados

- Armazenar dados de usuários com sistema de gamificação (pontos XP)
- Gerenciar tutoriais de reutilização com categorização e níveis de dificuldade
- Registrar progresso individual de cada usuário
- Manter estatísticas ambientais atualizadas
- Implementar sistema de curtidas e avaliações
- Garantir integridade referencial e consistência dos dados

---

## 🗂️ Estrutura do Repositório

```
ecotext-database/
├── database/
│   ├── schema.sql              # Definição completa do esquema
│   ├── inserts.sql            # Dados de exemplo
│   ├── queries.sql            # Consultas demonstrativas
│   └── ecotext_diagram.png    # Diagrama ER do banco
├── docs/
│   ├── relatorio_projeto.md   # Relatório técnico completo
│   └── normalizacao.md        # Processo de normalização
├── README.md                  # Este arquivo
├── .gitignore                # Arquivos ignorados pelo Git
└── LICENSE                   # Licença MIT
```

---

## 🗄️ Modelo de Dados

### Entidades Principais

O banco de dados é composto por **8 tabelas principais**:

| Tabela | Descrição | Registros |
|--------|-----------|-----------|
| `categorias` | Categorias dos tutoriais | 5 |
| `usuarios` | Dados dos usuários | 7+ |
| `tutoriais` | Tutoriais de reutilização | 10 |
| `materiais` | Materiais necessários | 40+ |
| `passos_tutorial` | Passo a passo detalhado | 30+ |
| `progresso_usuarios` | Acompanhamento de progresso | 20+ |
| `curtidas_tutoriais` | Sistema de curtidas | 30+ |
| `estatisticas_ambientais` | Dados de impacto | 8 |

### Relacionamentos

```
categorias (1) ─────< (N) tutoriais
tutoriais (1) ─────< (N) materiais
tutoriais (1) ─────< (N) passos_tutorial
usuarios (1) ─────< (N) progresso_usuarios
tutoriais (1) ─────< (N) progresso_usuarios
usuarios (1) ─────< (N) curtidas_tutoriais
tutoriais (1) ─────< (N) curtidas_tutoriais
```

---

## 🚀 Como Usar

### Pré-requisitos

- SQLite 3.40 ou superior
- Cliente SQL (recomendado: DB Browser for SQLite, DBeaver ou linha de comando)

### Instalação

#### 1. Clone o repositório

```bash
git clone https://github.com/EmmanuelSanttos/ecotext-database.git
cd ecotext-database
```

#### 2. Crie o banco de dados

```bash
cd database
sqlite3 ecotext.db < schema.sql
```

#### 3. Insira os dados de exemplo

```bash
sqlite3 ecotext.db < inserts.sql
```

#### 4. Execute consultas de teste

```bash
sqlite3 ecotext.db < queries.sql
```

### Uso via Linha de Comando

```bash
# Abrir o banco de dados
sqlite3 database/ecotext.db

# Listar tabelas
.tables

# Ver estrutura de uma tabela
.schema tutoriais

# Executar consulta
SELECT * FROM categorias;

# Sair
.quit
```

---

## 📊 Consultas Principais

### 1. Listar Tutoriais por Categoria

```sql
SELECT 
    t.titulo,
    c.nome AS categoria,
    t.dificuldade,
    t.tempo_estimado,
    t.curtidas
FROM tutoriais t
INNER JOIN categorias c ON t.categoria_id = c.id
WHERE c.nome = 'Decoração'
ORDER BY t.curtidas DESC;
```

### 2. Progresso de um Usuário

```sql
SELECT 
    u.nome,
    t.titulo AS tutorial,
    p.concluido,
    p.data_conclusao,
    p.avaliacao
FROM progresso_usuarios p
INNER JOIN usuarios u ON p.usuario_id = u.id
INNER JOIN tutoriais t ON p.tutorial_id = t.id
WHERE u.email = 'maria.silva@email.com';
```

### 3. Ranking de Usuários

```sql
SELECT 
    nome,
    pontos_xp,
    nivel,
    COUNT(p.tutorial_id) AS tutoriais_concluidos
FROM usuarios u
LEFT JOIN progresso_usuarios p ON u.id = p.usuario_id AND p.concluido = 1
GROUP BY u.id
ORDER BY pontos_xp DESC
LIMIT 10;
```

### 4. Tutorial com Materiais

```sql
SELECT 
    t.titulo,
    m.nome AS material,
    m.quantidade,
    m.unidade
FROM tutoriais t
INNER JOIN materiais m ON t.id = m.tutorial_id
WHERE t.id = 2;
```

---

## 🔧 Recursos Avançados

### Triggers Implementados

- **Atualização automática de timestamps** (`updated_at`)
- **Cálculo automático de pontos XP** ao concluir tutoriais
- **Contadores de curtidas** incrementados/decrementados automaticamente

### Views Disponíveis

- `vw_tutoriais_completos` - Tutoriais com estatísticas agregadas
- `vw_progresso_usuarios` - Visão completa do progresso
- `vw_ranking_usuarios` - Ranking ordenado por XP

### Índices para Performance

Índices criados em:
- Chaves estrangeiras (JOINs otimizados)
- Campos de busca (`email`, `titulo`, `dificuldade`)
- Campos de filtro (`concluido`, `categoria_id`)

---

## 📈 Normalização

O banco de dados foi normalizado até a **Terceira Forma Normal (3FN)**:

### 1FN - Primeira Forma Normal
✅ Todos os atributos são atômicos  
✅ Não há grupos repetitivos  
✅ Cada coluna contém apenas um valor

### 2FN - Segunda Forma Normal
✅ Satisfaz 1FN  
✅ Todos os atributos não-chave dependem da chave primária completa  
✅ Eliminadas dependências parciais

### 3FN - Terceira Forma Normal
✅ Satisfaz 2FN  
✅ Não há dependências transitivas  
✅ Atributos não-chave dependem apenas da chave primária

**Exemplo de Normalização:**

**Antes (Não Normalizado):**
```
Tutorial: [id, titulo, categoria_nome, mat1, mat2, mat3, ...]
```

**Depois (3FN):**
```
Tutorial: [id, titulo, categoria_id]
Categoria: [id, nome]
Materiais: [id, tutorial_id, nome, quantidade]
```

---

## 🔒 Integridade Referencial

### Constraints Implementadas

- **Chaves Primárias**: Todas as tabelas possuem PK auto-incrementada
- **Chaves Estrangeiras**: Relacionamentos garantidos com ON DELETE CASCADE/RESTRICT
- **Check Constraints**: Validações de domínio (ex: `dificuldade IN ('Fácil', 'Médio', 'Difícil')`)
- **Unique Constraints**: Garantia de unicidade (ex: email de usuário)
- **Not Null**: Campos obrigatórios definidos

### Estratégias de Deleção

```sql
-- CASCADE: Remove registros dependentes automaticamente
FOREIGN KEY (tutorial_id) REFERENCES tutoriais(id) ON DELETE CASCADE

-- RESTRICT: Impede deleção se houver dependentes
FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE RESTRICT
```

---

## 📚 Documentação Adicional

- [Processo de Normalização](docs/normalizacao.md)
- [Diagrama ER](database/ecotext_diagram.png)

---

## 🛠️ Tecnologias Utilizadas

- **Banco de Dados**: SQLite 3.40+
- **Controle de Versão**: Git
- **Hospedagem**: GitHub
- **Documentação**: Markdown

---

## 📊 Estatísticas do Projeto

- **8 Tabelas** principais
- **3 Views** auxiliares
- **8 Índices** para otimização
- **6 Triggers** para automação
- **23 Consultas** demonstrativas
- **100+ Registros** de exemplo

---

## 🤝 Como Contribuir

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'feat: Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

### Padrão de Commits

Seguimos o [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` Nova funcionalidade
- `fix:` Correção de bug
- `docs:` Documentação
- `refactor:` Refatoração de código
- `test:` Testes
- `chore:` Tarefas de manutenção

---

## 👨‍💻 Autor

**Aldo Emanuel dos Santos**

- GitHub: [@EmmanuelSanttos](https://github.com/EmmanuelSanttos)

---

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

## 🌟 Agradecimentos

- **UFMS** - Universidade Federal de Mato Grosso do Sul
- **Comunidade Open Source** - Ferramentas e recursos

---

## 📞 Suporte

Para dúvidas ou sugestões:

- Abra uma [Issue](https://github.com/EmmanuelSanttos/ecotext-database/issues)

---

**Desenvolvido com 💚 para um mundo mais sustentável**

---

## 🔗 Links Relacionados

- [EcoText Frontend](https://emmanuelsanttos.github.io/ecotext-vuejs/)
- [Repositório Frontend](https://github.com/EmmanuelSanttos/ecotext-vuejs)
- [Documentação UFMS Digital](https://ufms.br/)

---

*Última atualização: Novembro 2025*