FROM node:lts-alpine
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY . .
ENV PORT=80
EXPOSE 80
USER node
CMD ["node", "server.js"]
