# Log Receiver

Backend minimalista em Elixir/Phoenix para receber e registrar logs via HTTP.

## Descrição

Este projeto expõe um único endpoint HTTP para receber logs externos, registrá-los no stdout em formato JSON estruturado e retornar uma confirmação.

## Funcionalidades

- **POST /logs** - Recebe logs externos e os registra no stdout
- **GET /** - Health check endpoint

## Estrutura do Log

O endpoint `/logs` aceita um payload JSON com os seguintes campos (todos opcionais):

```json
{
  "source": "nome-da-aplicacao",
  "level": "info",
  "message": "mensagem do log",
  "metadata": {
    "key": "value"
  }
}
```

**Resposta:**

```json
{
  "status": "received",
  "timestamp": "2026-01-13T12:00:00.000Z",
  "log": {
    "timestamp": "2026-01-13T12:00:00.000Z",
    "source": "nome-da-aplicacao",
    "level": "info",
    "message": "mensagem do log",
    "metadata": {
      "key": "value"
    }
  }
}
```

## Configuração

### Variáveis de Ambiente

- `PORT` - Porta do servidor (padrão: 8080 em produção, 4000 em desenvolvimento)
- `SECRET_KEY_BASE` - Chave secreta para assinatura de sessões (opcional, tem um padrão)

## Desenvolvimento Local

### Opção 1: Usando Docker Compose (Recomendado)

**Pré-requisitos:**
- Docker
- Docker Compose

**Iniciar o projeto:**

```bash
# Construir e iniciar o container
docker-compose up

# Ou em background
docker-compose up -d

# Ver logs
docker-compose logs -f log_receiver
```

O servidor estará disponível em `http://localhost:4000`

**Comandos úteis:**

```bash
# Parar o container
docker-compose down

# Reconstruir após mudanças no Dockerfile
docker-compose up --build

# Acessar o shell do container
docker-compose exec log_receiver sh

# Executar comandos Mix dentro do container
docker-compose exec log_receiver mix deps.get
docker-compose exec log_receiver mix compile
```

### Opção 2: Instalação Local (Sem Docker)

**Pré-requisitos:**
- Elixir 1.14+
- Erlang/OTP 24+

**Instalação:**

```bash
# Instalar dependências
mix deps.get

# Compilar o projeto
mix compile
```

**Executar em Desenvolvimento:**

```bash
mix phx.server
```

O servidor estará disponível em `http://localhost:4000`

### Testar o Endpoint

```bash
# Health check
curl http://localhost:4000/

# Enviar um log
curl -X POST http://localhost:4000/logs \
  -H "Content-Type: application/json" \
  -d '{
    "source": "test-app",
    "level": "info",
    "message": "Test log message",
    "metadata": {"user_id": 123}
  }'
```

## Deploy no Railway

### Método 1: Via GitHub

1. Faça push do código para um repositório GitHub
2. Conecte o repositório ao Railway
3. O Railway detectará automaticamente o projeto Elixir
4. O deploy será feito automaticamente

### Método 2: Via Railway CLI

```bash
# Instalar Railway CLI
npm install -g @railway/cli

# Login
railway login

# Inicializar projeto
railway init

# Deploy
railway up
```

### Configuração no Railway

O projeto está configurado para:
- Ler a porta da variável de ambiente `PORT` (fornecida automaticamente pelo Railway)
- Usar logging JSON estruturado para stdout
- Não requer banco de dados ou outros serviços externos

## Estrutura do Projeto

```
log_receiver/
├── config/           # Configurações por ambiente
├── lib/
│   ├── log_receiver/
│   │   ├── application.ex    # Supervisor principal
│   │   └── json_logger.ex    # Formatador JSON para logs
│   └── log_receiver_web/
│       ├── controllers/
│       │   ├── log_controller.ex      # Controlador de logs
│       │   ├── health_controller.ex   # Health check
│       │   └── error_json.ex          # Tratamento de erros
│       ├── endpoint.ex       # Endpoint Phoenix
│       └── router.ex         # Rotas
├── mix.exs          # Definição do projeto e dependências
├── Procfile         # Comando para Railway
└── README.md
```

## Logging

Os logs são escritos no stdout em formato JSON estruturado, facilitando a integração com sistemas de observabilidade como Railway Logs, Datadog, CloudWatch, etc.

Exemplo de log no stdout:

```json
{
  "timestamp": "2026-01-13T12:00:00.000Z",
  "source": "test-app",
  "level": "info",
  "message": "Test log message",
  "metadata": {"user_id": 123}
}
```

## Tecnologias

- **Elixir** ~> 1.14
- **Phoenix** ~> 1.7
- **Plug Cowboy** - Servidor HTTP
- **Jason** - Parsing e encoding JSON

## Licença

Este projeto é de domínio público, criado apenas para fins de demonstração.
