# Stage de producción
FROM node:20-alpine3.20 AS production

WORKDIR /usr/src/app

# Copiar solo dependencias de producción
COPY package.json yarn.lock ./
RUN yarn install --production

# Copiar código compilado desde stage 'builder'
COPY --from=builder /usr/src/app/dist ./dist

# Copiar .env
COPY .env .env

EXPOSE 3000

CMD ["node", "dist/main"]