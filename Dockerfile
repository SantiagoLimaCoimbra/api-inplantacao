# 1. IMAGEM BASE: Começamos com uma imagem oficial do Node.js.
# A tag '20-alpine' usa a versão 20 do Node em um sistema operacional mínimo (Alpine Linux),
# o que deixa nossa imagem final bem levinha.
FROM node:20-alpine

# 2. DIRETÓRIO DE TRABALHO: Cria uma pasta dentro do container para colocar nosso código.
# Todos os comandos a seguir serão executados a partir daqui.
WORKDIR /app

# 3. COPIAR DEPENDÊNCIAS: Copia os arquivos de definição de pacotes.
# Copiamos eles primeiro, separadamente, para aproveitar o cache do Docker.
# Se não mudarmos as dependências, o Docker não vai reinstalar tudo de novo.
COPY package.json package-lock.json ./

# 4. INSTALAR DEPENDÊNCIAS: Roda o comando 'npm install' dentro do container.
# O '--only=production' é uma boa prática para não instalar dependências de desenvolvimento.
RUN npm install --only=production

# 5. COPIAR CÓDIGO-FONTE: Agora sim, copia o resto do código da nossa aplicação.
COPY . .

# 6. EXPOR A PORTA: Avisa ao Docker que nossa aplicação, dentro do container,
# vai usar a porta 3000.
EXPOSE 3000

# 7. COMANDO DE INICIALIZAÇÃO: O comando que será executado quando o container iniciar.
# É o mesmo que você usa para rodar a API localmente.
CMD [ "node", "index.js" ]