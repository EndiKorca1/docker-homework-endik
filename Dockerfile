FROM maven:3.8.1-openjdk-8 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn package -DskipTests
FROM eclipse-temurin:8-jre-jammy
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

CMD ["java", "-Dspring.profiles.active=prod", "-Dspring.datasource.url=jdbc:postgresql://some-postgres:5432/blood", "-jar", "app.jar"]

EXPOSE 9095
