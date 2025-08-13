FROM ruby:3.3

# Instala dependências básicas
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libpq-dev \
  nodejs \
  postgresql-client \
  && rm -rf /var/lib/apt/lists/*

# Define diretório da aplicação
WORKDIR /app

# Copia os arquivos de Gemfile primeiro (para cache de layer)
COPY Gemfile Gemfile.lock ./

# Configura o bundler para ambiente de desenvolvimento (sem modo frozen)
RUN bundle config set --local path '/usr/local/bundle' && \
    bundle config set --local without 'production' && \
    bundle install

# Copia o restante da aplicação
COPY . .

# Dá permissão de execução pro entrypoint (caso você use)
COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh

# Define o entrypoint
ENTRYPOINT ["entrypoint.sh"]

# Expõe a porta padrão Rails
EXPOSE 3000

# Comando padrão: Rails server rodando em modo dev
CMD ["bin/rails", "server", "-b", "0.0.0.0"]
