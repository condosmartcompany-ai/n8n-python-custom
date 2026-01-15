FROM n8nio/n8n:latest

USER root

# Atualiza a lista de pacotes e instala Python 3 e PIP (Usando apt-get do Debian)
RUN apt-get update && apt-get install -y python3 python3-pip

# Limpa o cache para deixar a imagem menor (opcional, mas recomendado)
RUN rm -rf /var/lib/apt/lists/*

# Volta para o usuário padrão do n8n
USER node
