FROM maven:3.9.9-eclipse-temurin-17 AS build

ARG SERVICE_PATH
ARG JAR_NAME
WORKDIR /workspace
COPY ${SERVICE_PATH}/pom.xml ./pom.xml
COPY ${SERVICE_PATH}/src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S app && adduser -S app -G app
ARG JAR_NAME
ARG APP_PORT=10000
COPY --from=build --chown=app:app /workspace/target/${JAR_NAME}-0.0.1-SNAPSHOT.jar /app/app.jar
EXPOSE ${APP_PORT}
USER app
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
