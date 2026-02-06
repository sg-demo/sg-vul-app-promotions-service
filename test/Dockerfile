# Service: promotions-service
# Owner: team-growth
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/promotions-service
FROM openjdk:17.0.2-slim-bullseye
LABEL org.opencontainers.image.title="promotions-service-test"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
