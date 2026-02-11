FROM node:20-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

# Copia a pasta assets para o container
COPY src/data/assets /app/src/data/assets

CMD ["node", "src/index.js"]