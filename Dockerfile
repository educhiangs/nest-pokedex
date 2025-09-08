# Stage de desarrollo
FROM node:20-alpine3.20 AS development

WORKDIR /usr/src/app

# Copiar archivos de dependencias
COPY package.json yarn.lock ./

# Instalar todas las dependencias
RUN yarn install

# Copiar todo el código
COPY . .

# Exponer el puerto
# EXPOSE 3000

# Comando para desarrollo
# CMD ["yarn", "start:dev"]
CMD ["node", "dist/main"]

# Stage de producción
FROM node:20-alpine3.20 AS production

WORKDIR /usr/src/app

COPY package.json yarn.lock ./

# Instalar solo dependencias de producción
RUN yarn install --production

# Copiar el código compilado desde el stage de desarrollo
COPY --from=development /usr/src/app/dist ./dist

# EXPOSE 3000

CMD ["node", "dist/main"]