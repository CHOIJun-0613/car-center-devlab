FROM gradle:7-jdk17 AS build
WORKDIR /app

COPY . .

RUN ls -l

# Gradle 빌드 캐시 활성화
RUN --mount=type=cache,target=/root/.gradle/caches \
    gradle clean build -x test --no-daemon

# COPY ./gradlew .
# RUN ls -al ./gradlew
# RUN chmod +x ./gradlew
# RUN ./gradlew build --no-daemon

# 런타임 스테이지
FROM openjdk:17-jdk-slim
WORKDIR /app
# 빌드 스테이지에서 생성된 JAR 파일 복사
COPY --from=build /app/build/libs/car-center-backend-0.0.1-SNAPSHOT.jar app.jar
RUN ls -al
# COPY /app/build/libs/car-center-backend-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
