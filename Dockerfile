# Stage de producción
FROM node:20-alpine3.20 AS production

WORKDIR /usr/src/app

COPY package.json yarn.lock ./

RUN yarn install --production

# Copiar el código compilado
COPY --from=development /usr/src/app/dist ./dist

# Copiar .env (necesario para variables de entorno)
COPY .env .env

EXPOSE 3000

CMD ["node", "dist/main"]