# 🐳 Guia Rápido Docker

## Iniciar o Projeto

### Primeira vez:

```bash
# Construir e iniciar
docker-compose up --build
```

### Próximas vezes:

```bash
# Iniciar
docker-compose up

# Ou em background (modo daemon)
docker-compose up -d
```

## Acessar a Aplicação

- **URL:** http://localhost:4000
- **Health Check:** http://localhost:4000/
- **Endpoint de Logs:** http://localhost:4000/logs (POST)

## Comandos Úteis

### Gerenciar containers:

```bash
# Ver logs em tempo real
docker-compose logs -f

# Parar containers
docker-compose down

# Parar e remover volumes
docker-compose down -v

# Reiniciar
docker-compose restart

# Ver status
docker-compose ps
```

### Executar comandos dentro do container:

```bash
# Acessar shell do container
docker-compose exec log_receiver sh

# Executar comandos Mix
docker-compose exec log_receiver mix deps.get
docker-compose exec log_receiver mix compile
docker-compose exec log_receiver mix test

# Abrir console interativo do Elixir
docker-compose exec log_receiver iex -S mix
```

### Desenvolvimento:

```bash
# Reconstruir após mudanças no Dockerfile ou dependências
docker-compose up --build

# Forçar reconstrução completa
docker-compose build --no-cache
docker-compose up
```

## Testar a API

### Health Check:

```bash
curl http://localhost:4000/
```

**Resposta esperada:**
```json
{
  "status": "ok",
  "service": "log_receiver",
  "timestamp": "2026-01-13T12:00:00.000Z"
}
```

### Enviar um Log:

```bash
curl -X POST http://localhost:4000/logs \
  -H "Content-Type: application/json" \
  -d '{
    "source": "minha-aplicacao",
    "level": "info",
    "message": "Mensagem de teste",
    "metadata": {
      "user_id": 123,
      "action": "login"
    }
  }'
```

**Resposta esperada:**
```json
{
  "status": "received",
  "timestamp": "2026-01-13T12:00:00.000Z",
  "log": {
    "timestamp": "2026-01-13T12:00:00.000Z",
    "source": "minha-aplicacao",
    "level": "info",
    "message": "Mensagem de teste",
    "metadata": {
      "user_id": 123,
      "action": "login"
    }
  }
}
```

### Usando PowerShell (Windows):

```powershell
# Health Check
Invoke-WebRequest -Uri http://localhost:4000/ -Method GET

# Enviar Log
$body = @{
    source = "minha-aplicacao"
    level = "info"
    message = "Mensagem de teste"
    metadata = @{
        user_id = 123
        action = "login"
    }
} | ConvertTo-Json

Invoke-WebRequest -Uri http://localhost:4000/logs `
    -Method POST `
    -ContentType "application/json" `
    -Body $body
```

## Troubleshooting

### Porta 4000 já está em uso:

```bash
# Parar o container que está usando a porta
docker-compose down

# Ou mudar a porta no docker-compose.yml
# Alterar "4000:4000" para "8080:4000"
```

### Container não inicia:

```bash
# Ver logs detalhados
docker-compose logs log_receiver

# Reconstruir do zero
docker-compose down -v
docker-compose build --no-cache
docker-compose up
```

### Mudanças no código não aparecem:

O volume está configurado para hot-reload, mas se não funcionar:

```bash
# Reiniciar o container
docker-compose restart

# Ou reconstruir
docker-compose up --build
```

### Limpar tudo e começar do zero:

```bash
# Parar containers e remover volumes
docker-compose down -v

# Remover imagens antigas
docker image prune -a

# Reconstruir
docker-compose up --build
```

## Estrutura do Docker

### Dockerfile
- Baseado em `elixir:1.15.0-alpine` (imagem leve)
- Instala Hex e Rebar
- Compila o projeto
- Expõe porta 4000

### docker-compose.yml
- Serviço `log_receiver`
- Volume montado para hot-reload
- Healthcheck configurado
- Variáveis de ambiente para desenvolvimento

### .dockerignore
- Exclui arquivos desnecessários da build
- Melhora performance do build
- Reduz tamanho da imagem

## Próximos Passos

Após validar localmente com Docker, você pode fazer o deploy no Railway:

1. Fazer commit do código
2. Push para GitHub
3. Conectar repositório ao Railway
4. Railway detectará automaticamente o Elixir e fará o deploy

O Railway **não usa** o Docker Compose - ele usa buildpacks nativos do Elixir, mas você pode desenvolver localmente com Docker e fazer deploy no Railway sem problemas.

