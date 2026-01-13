# Usar imagem oficial do Elixir
FROM elixir:1.15.0-alpine

# Instalar dependências do sistema
RUN apk add --no-cache \
    build-base \
    git \
    nodejs \
    npm

# Criar diretório da aplicação
WORKDIR /app

# Instalar Hex e Rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Copiar arquivos de dependências
COPY mix.exs ./

# Instalar dependências
RUN mix deps.get

# Copiar código da aplicação
COPY . .

# Compilar o projeto
RUN mix compile

# Expor porta
EXPOSE 4000

# Comando para iniciar o servidor
CMD ["mix", "phx.server"]

