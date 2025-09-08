# Stage de desarrollo (build)
FROM node:20-alpine3.20 AS development

WORKDIR /usr/src/app

# Copiar archivos de dependencias
COPY package.json yarn.lock ./

# Instalar todas las dependencias (incluye devDependencies)
RUN yarn install

# Copiar todo el código
COPY . .

# Compilar el proyecto NestJS
RUN yarn build

# Puedes dejar un CMD para debug si lo usas como contenedor dev
# CMD ["yarn", "start:dev"]


# Stage de producción
FROM node:20-alpine3.20 AS production

WORKDIR /usr/src/app

COPY package.json yarn.lock ./

# Instalar solo dependencias de producción
RUN yarn install --production

# Copiar el código compilado desde el stage de build
COPY --from=development /usr/src/app/dist ./dist

# Exponer el puerto
EXPOSE 3000

# Comando final
CMD ["node", "dist/main"]
