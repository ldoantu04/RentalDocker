# ==================== STAGE 1: Build ====================
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

# Copy pom.xml trước để cache dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code và build JAR
COPY src ./src
RUN mvn clean package -DskipTests -B

# ==================== STAGE 2: Runtime ====================
FROM eclipse-temurin:17-jre

WORKDIR /app

# Copy file JAR từ stage build
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
