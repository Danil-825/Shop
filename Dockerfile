# syntax = docker/dockerfile:1

ARG RUBY_VERSION=3.4.9
FROM docker.io/library/ruby:$RUBY_VERSION-slim

WORKDIR /rails

# Устанавливаем все необходимые зависимости для сборки гемов
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    curl \
    libjemalloc2 \
    libvips \
    libpq-dev \
    build-essential \
    git \
    pkg-config \
    libyaml-dev \
    libssl-dev \
    zlib1g-dev \
    libreadline-dev \
    libffi-dev \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Копируем Gemfile и устанавливаем гемы
COPY Gemfile Gemfile.lock ./
RUN bundle config set --local without 'development test' && \
    bundle install && \
    rm -rf ~/.bundle/ "/usr/local/bundle"/ruby/*/cache "/usr/local/bundle"/ruby/*/bundler/gems/*/.git

# Копируем все файлы
COPY . .

# Исправляем shebang в бинарниках
RUN find bin -type f -exec sed -i 's/\r$//' {} \; && \
    chmod +x bin/*

# Создаем пользователя
RUN groupadd --system --gid 1000 rails && \
    useradd rails --uid 1000 --gid 1000 --create-home --shell /bin/bash

# Настройка прав
RUN chown -R rails:rails /rails
USER rails:rails

EXPOSE 3000
CMD ["./bin/rails", "server", "-b", "0.0.0.0"]