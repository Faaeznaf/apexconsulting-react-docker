# stage 1 - Build

FROM node:24.8.0 AS builder

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .    

ENV CHOKIDAR_USEPOLLING=true


ENV REACT_APP_ENVIRONMENT=development

RUN npm run build

# Stage 2 - Serve app with nginx server 

FROM nginx:alpine
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY --from=builder /app/build /usr/share/nginx/html

EXPOSE 80   

CMD ["nginx", "-g", "daemon off;"]
