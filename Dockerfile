# Stage de build
FROM node:20-alpine3.20 AS builder

WORKDIR /var/www/pokedex

# Copiar dependencias
COPY package.json yarn.lock tsconfig.json tsconfig.build.json ./

# Instalar TODAS las dependencias (incluye devDependencies)
RUN yarn install

# Copiar el resto del código
COPY . .

# Compilar NestJS (usa @nestjs/cli desde devDependencies)
RUN yarn build


# Stage de producción
FROM node:20-alpine3.20 AS production

WORKDIR /var/www/pokedex

# Copiar dependencias de producción
COPY package.json yarn.lock ./
RUN yarn install --production

# Copiar solo el código compilado
COPY --from=builder /var/www/pokedex/dist ./dist

# Copiar .env
# COPY .env .env

# EXPOSE 3000

CMD ["node", "dist/main"]
