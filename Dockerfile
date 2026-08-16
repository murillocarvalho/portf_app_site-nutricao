FROM node:22-slim AS build

WORKDIR /app

COPY . /app

RUN npm install

FROM node:22-alpine

WORKDIR /app

COPY --from=build /app /app

CMD ["npm", "start"]