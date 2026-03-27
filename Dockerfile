FROM node:22-alpine

WORKDIR /app

COPY package*.json ./
RUN if [ -f package.json ]; then npm ci; else echo "package.json ainda não criado"; fi

COPY . .

EXPOSE 5173

CMD ["sh", "-c", "if [ -f package.json ]; then npm run dev -- --host 0.0.0.0; else echo 'frontend bootstrap pendente' && sleep infinity; fi"]
