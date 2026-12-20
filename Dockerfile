FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
COPY checkstyle.xml .
COPY application.properties .
COPY src ./src

RUN mvn clean package

FROM eclipse-temurin:21-jre AS runtime

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar
COPY --from=build /app/application.properties .

ENTRYPOINT ["java", "-jar", "app.jar"]
