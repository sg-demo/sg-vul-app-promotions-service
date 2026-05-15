# syntax=docker/dockerfile:1
# Service: promotions-service
# Owner: team-growth
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM amazoncorretto:17.0.11-alpine3.19
LABEL org.opencontainers.image.title="promotions-service"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/promotions-service.jar /opt/app/promotions-service.jar
RUN useradd --system app && chown -R app /opt/app
USER app
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/promotions-service.jar"]
