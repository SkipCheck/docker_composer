#!/bin/bash

echo "Сборка микросервисов..."
mvn clean package -DskipTests

echo "Запуск инфраструктуры..."
docker-compose up -d zookeeper kafka postgres

echo "Ожидание запуска Kafka и PostgreSQL..."
sleep 30

echo "Запуск Service Discovery и Config Service..."
docker-compose up -d discovery-service config-service

echo "Ожидание запуска конфигурационных сервисов..."
sleep 20

echo "Запуск основных сервисов..."
docker-compose up -d gateway-service user-service notification-service kafka-ui

echo "Ожидание запуска всех сервисов..."
sleep 30

echo "Проверка статуса сервисов..."
docker-compose ps

echo "Проверка Eureka..."
curl http://localhost:8761

echo "Проверка конфигурационного сервера..."
curl http://localhost:8888/user-service/docker

echo "Все сервисы запущены!"
echo "API Gateway: http://localhost:8080"
echo "Eureka Dashboard: http://localhost:8761"
echo "Kafka UI: http://localhost:8083"
echo "User Service: http://localhost:8081"
echo "Notification Service: http://localhost:8082"