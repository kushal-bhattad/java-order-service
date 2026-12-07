# order-service — DEMO REPO (INTENTIONALLY "VULNERABLE" FOR PIPELINE DEMO PURPOSES ONLY)
# Do not deploy. See README.md.
FROM eclipse-temurin:21.0.13_11-jdk-jammy

WORKDIR /app
COPY target/order-service.jar /app/order-service.jar
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

ENTRYPOINT ["/app/entrypoint.sh"]
