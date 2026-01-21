FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Dependências do sistema + .NET
RUN apt-get update && apt-get install -y \
    curl \
    tar \
    git \
    ca-certificates \
    sudo \
    libicu70 \
    libkrb5-3 \
    zlib1g \
    && rm -rf /var/lib/apt/lists/*

# Criar usuário runner
RUN useradd -m runner && echo "runner ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

WORKDIR /home/runner

# ARG para versão do runner (use --build-arg RUNNER_VERSION=vX.Y.Z no build)
ARG RUNNER_VERSION=v2.329.0
RUN curl -L -o actions-runner.tar.gz https://github.com/actions/runner/releases/download/${RUNNER_VERSION}/actions-runner-linux-x64-${RUNNER_VERSION#v}.tar.gz \
    && tar xzf actions-runner.tar.gz \
    && rm actions-runner.tar.gz

# Instalar dependências oficiais do runner
RUN ./bin/installdependencies.sh

# Copiar entrypoint
COPY --chown=runner:runner entrypoint.sh /home/runner/entrypoint.sh
RUN chmod +x /home/runner/entrypoint.sh

USER runner

ENTRYPOINT ["./entrypoint.sh"]
