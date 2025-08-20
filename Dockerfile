# ==========================
# 1. Build Stage
# ==========================
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Copy pom.xml and download dependencies first (for caching)
COPY pom.xml .
RUN mvn dependency:go-offline

# Copy source and build the project
COPY src ./src
RUN mvn clean package -DskipTests

# ==========================
# 2. Runtime Stage
# ==========================
FROM eclipse-temurin:21-jdk
WORKDIR /app

# Copy only the built JAR from build stage
COPY --from=build /app/target/*.jar app.jar

# Expose Spring Boot default port
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
