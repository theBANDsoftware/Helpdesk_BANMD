# Bygg React
FROM node:22-alpine AS frontend-build
WORKDIR /frontend

COPY frontend/package*.json ./
RUN npm ci

COPY frontend/ .
RUN npm run build


# Bygg Spring Boot
FROM maven:3.9-eclipse-temurin-21 AS backend-build
WORKDIR /backend

COPY backend/helpdesk/ .
RUN mvn -B clean package -DskipTests


# Slutlig container
FROM eclipse-temurin:21-jre

RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx supervisor \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/nginx/sites-enabled/default

WORKDIR /app

COPY --from=backend-build /backend/target/*.jar /app/app.jar
COPY --from=frontend-build /frontend/dist/ /usr/share/nginx/html/

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

EXPOSE 8080

CMD ["/usr/bin/supervisord", "-n"]