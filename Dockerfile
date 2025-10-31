FROM node:18-alpine

WORKDIR /app
COPY package*.json ./
RUN npm install --production   # production only

COPY . .
EXPOSE 3000

ENV NODE_ENV=docker

CMD ["node", "app.js"]