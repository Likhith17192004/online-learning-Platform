# Multi-stage build: uses Maven Wrapper only (no global Maven install).
# Build context: repository root (contains learnflow/).
FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
COPY learnflow/ learnflow/
WORKDIR /src/learnflow
RUN sed -i 's/\r$//' mvnw \
    && chmod +x mvnw \
    && ./mvnw -B -ntp -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /src/learnflow/target/learnflow-*.jar /app/app.jar
EXPOSE 8080
ENV JAVA_OPTS="-XX:+UseContainerSupport -XX:MaxRAMPercentage=75.0"
ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar /app/app.jar"]
