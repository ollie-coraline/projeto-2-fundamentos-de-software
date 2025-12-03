# Desafio 2 — Volumes e Persistência

## Objetivo
Demonstrar persistência de dados usando volumes Docker com PostgreSQL, mostrando que os dados permanecem intactos mesmo após a remoção e recriação dos containers.

## Estrutura do Projeto
```
desafio2/
├── docker-compose.yml  # Orquestração dos serviços
├── init.sql            # Script de inicialização do banco
├── testar.bat          # Script de teste para Windows
└── README.md           # Esta documentação
```

## Arquitetura

### Serviços Configurados:
1. **PostgreSQL 15** (`banco-desafio2`)
   - Porta: 5432
   - Banco: `meubanco`
   - Usuário: `admin`
   - Senha: `senha123`
   - Volume: `dados-postgres` (persistência)

2. **PgAdmin 4** (`pgadmin-desafio2`) - Opcional
   - Porta: 5050
   - Interface web para gerenciamento
   - Email: `admin@admin.com`
   - Senha: `admin123`

### Rede:
- Rede Docker customizada: `rede-desafio2`
- Comunicação isolada entre os serviços

## Como Executar

### Pré-requisitos
- Docker Desktop instalado
- Docker Compose incluso
- Terminal PowerShell ou Prompt de Comando

### Passo a Passo

1. **Navegue até a pasta do projeto:**
   ```powershell
   cd desafio2
   ```

2. **Suba os containers:**
   ```powershell
   docker-compose up -d
   ```

3. **Aguarde a inicialização (15-20 segundos):**
   ```powershell
   timeout /t 20
   ```

4. **Execute o script de teste:**
   ```powershell
   testar.bat
   ```

5. **Para testar a persistência:**
   ```powershell
   # Parar containers (mantém volume)
   docker-compose down
   
   # Verificar volume
   docker volume ls
   
   # Subir novamente
   docker-compose up -d
   
   # Verificar dados
   docker exec banco-desafio2 psql -U admin -d meubanco -c "SELECT * FROM usuarios;"
   ```

## Dados Iniciais

### Tabela `usuarios`:
| id | nome          | email           | criado_em                  |
|----|---------------|-----------------|----------------------------|
| 1  | João Silva    | joao@email.com  | 2025-12-02 20:36:28.35369  |
| 2  | Maria Souza   | maria@email.com | 2025-12-02 20:36:28.35369  |
| 3  | Carlos Santos | carlos@email.com| 2025-12-02 20:36:28.35369  |

### Tabela `pedidos`:
| id | usuario_id | produto  | quantidade | data_pedido              |
|----|------------|----------|------------|--------------------------|
| 1  | 1          | Notebook | 1          | 2025-12-02 20:36:28.38699|
| 2  | 1          | Mouse    | 2          | 2025-12-02 20:36:28.38699|
| 3  | 2          | Teclado  | 1          | 2025-12-02 20:36:28.38699|
| 4  | 3          | Monitor  | 1          | 2025-12-02 20:36:28.38699|

## Comprovação de Persistência

### Teste Realizado:
1. **Execução inicial:** Containers criados, dados carregados do `init.sql`
2. **Verificação:** 3 usuários e 4 pedidos registrados
3. **Remoção:** `docker-compose down` (containers destruídos)
4. **Recriação:** `docker-compose up -d` (novos containers)
5. **Resultado:** **Dados intactos** - mesmos 3 usuários com IDs e timestamps idênticos

### Evidências:

#### 1. Volume Criado:
```json
{
  "CreatedAt": "2025-12-02T20:36:17Z",
  "Driver": "local",
  "Name": "desafio2_dados-postgres",
  "Mountpoint": "/var/lib/docker/volumes/desafio2_dados-postgres/.data"
}
```

#### 2. Containers em Execução:
```
NAMES              STATUS         PORTS
pgadmin-desafio2   Up 9 minutes   0.0.0.0:5050->80/tcp
banco-desafio2     Up 9 minutes   0.0.0.0:5432->5432/tcp
```

#### 3. Dados Persistidos (após recriação):
```
 id | nome          | email           | criado_em
----|---------------|-----------------|------------------------
  1 | João Silva    | joao@email.com  | 2025-12-02 20:36:28.35369
  2 | Maria Souza   | maria@email.com | 2025-12-02 20:36:28.35369
  3 | Carlos Santos | carlos@email.com| 2025-12-02 20:36:28.35369
```

## Comandos Úteis

### Monitoramento:
```powershell
# Ver containers
docker ps

# Ver logs do PostgreSQL
docker logs banco-desafio2

# Ver volumes
docker volume ls

# Inspecionar volume
docker volume inspect desafio2_dados-postgres
```

### Testes Manuais:
```powershell
# Adicionar novo usuário
docker exec banco-desafio2 psql -U admin -d meubanco -c "INSERT INTO usuarios (nome, email) VALUES ('Teste Persist', 'teste@email.com');"

# Verificar contagem
docker exec banco-desafio2 psql -U admin -d meubanco -c "SELECT COUNT(*) FROM usuarios;"

# Testar persistência do novo dado
docker-compose down
docker-compose up -d
docker exec banco-desafio2 psql -U admin -d meubanco -c "SELECT * FROM usuarios WHERE email = 'teste@email.com';"
```

### Limpeza:
```powershell
# Parar e remover containers (mantém volumes)
docker-compose down

# Parar e remover TUDO (containers + volumes)
docker-compose down -v

# Remover apenas o volume
docker volume rm desafio2_dados-postgres
```

## Acesso ao PgAdmin (Opcional)

- **URL:** http://localhost:5050
- **Credenciais:**
  - Email: `admin@admin.com`
  - Senha: `admin123`

### Configuração do Servidor no PgAdmin:
1. Clique em "Add New Server"
2. Na aba "General":
   - Name: `banco-desafio2`
3. Na aba "Connection":
   - Host name/address: `banco-desafio2`
   - Port: `5432`
   - Maintenance database: `meubanco`
   - Username: `admin`
   - Password: `senha123`

## Decisões Técnicas

1. **PostgreSQL vs SQLite:** Escolhi PostgreSQL por ser mais próximo de ambientes reais e suportar múltiplas conexões simultâneas.

2. **Volume Nomeado:** Ao invés de bind mounts, usei volume nomeado para melhor portabilidade e gerenciamento pelo Docker.

3. **Script de Inicialização:** O arquivo `init.sql` é montado no diretório especial `/docker-entrypoint-initdb.d/`, onde o PostgreSQL executa automaticamente scripts SQL na primeira inicialização.

4. **PgAdmin Opcional:** Incluído para facilitar visualização dos dados, mas não é obrigatório para o funcionamento.

5. **Script .bat:** Desenvolvido para Windows, simplificando testes para usuários locais.

## Critérios Atendidos

| Critério | Status | Justificativa |
|----------|--------|---------------|
| Uso correto de volumes | Feito | Volume nomeado `dados-postgres` configurado corretamente |
| Persistência comprovada | Feito | Dados mantidos após `docker-compose down` + `up -d` |
| Explicação no README | Feito | Esta documentação detalhada com resultados |
| Clareza e organização | Feito | Estrutura limpa, scripts funcionais |