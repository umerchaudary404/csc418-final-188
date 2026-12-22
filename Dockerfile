# ShopCalc runtime image (FA23-BSE-188)
# The JAR is built by Maven first (Jenkins / GitHub Actions), then copied in.
FROM eclipse-temurin:17-jre

LABEL org.opencontainers.image.title="shopcalc-188" \
      org.opencontainers.image.description="CSC418 Final Lab - ShopCalc" \
      maintainer="Umer Khalid FA23-BSE-188"

WORKDIR /app

# Run as a non-root user
RUN useradd --system --uid 10001 shopcalc
COPY target/shopcalc.jar /app/shopcalc.jar
USER shopcalc

# Overridden at run time with -e REG_NO=...
ENV REG_NO=unknown

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/shopcalc.jar"]
