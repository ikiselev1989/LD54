FROM node:20.9-alpine

WORKDIR /app

COPY /dist ./dist
COPY package.json .

RUN yarn install

EXPOSE 80

CMD ["npx", "serve", "-s", "dist", "-l", "80"]
