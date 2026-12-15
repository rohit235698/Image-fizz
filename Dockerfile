FROM node:alpine AS builder

WORKDIR /app

COPY *.json ./
RUN npm ci

COPY *.?s index.html ./
COPY public ./public
COPY src ./src

RUN npm run lint

RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html/Image-fizz
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]