FROM eclipse-temurin:17-jre

WORKDIR /app

# Le jar est produit par "mvn package" (stage Maven Package du pipeline)
COPY target/school-2.0.0.jar app.jar

# Port défini dans application.properties (server.port=8089)
EXPOSE 8089

ENTRYPOINT ["java", "-jar", "app.jar"]
