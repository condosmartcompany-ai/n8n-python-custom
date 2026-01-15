# Usa a versão estável específica que você quer
FROM n8nio/n8n:2.3.4

USER root

# 1. O n8n removeu o 'apk' (instalador). Vamos baixá-lo de volta usando ADD (recurso do Docker)
# Isso funciona mesmo se a imagem não tiver wget ou curl instalado.
ADD https://gitlab.alpinelinux.org/api/v4/projects/5/packages/generic/v2.14.4/x86_64/apk.static /usr/bin/apk

# 2. Damos permissão de execução para o instalador
RUN chmod +x /usr/bin/apk

# 3. Inicializamos o banco de dados de pacotes e instalamos o Python 3
RUN apk --no-cache --initdb add python3 py3-pip

# Volta para o usuário seguro do n8n
USER node
