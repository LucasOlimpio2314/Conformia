# ---------- build ----------
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app

# Dependências primeiro: ficam em cache enquanto o pom.xml não muda
COPY .mvn .mvn
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -B -q dependency:go-offline

COPY src src
RUN ./mvnw -B -q package -DskipTests

# ---------- runtime ----------
FROM eclipse-temurin:21-jre
WORKDIR /app

# Roda sem root
RUN useradd --system --uid 1001 conformia
USER conformia

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
