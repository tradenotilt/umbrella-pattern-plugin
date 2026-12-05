---
title: "PostgreSQL"
status: active
created: 2026-07-27
tags: [docker, database, self-hosted]
kind: self-hosted
---

## Назначение

Основная реляционная база данных. Хранит пользователей, транзакции,
метаданные.

## Параметры

- Порт: 5432
- Образ: `postgres:16-alpine`
- Данные: Docker volume `pgdata`

## Health-check

```bash
pg_isready -h localhost -p 5432
# или
docker exec pg-container pg_isready
```

## Lifecycle

always up

## Зависимости

- Docker
- Persistent volume

## Использование

Подключение через `psql` или любой PostgreSQL-клиент:
```
psql -h localhost -U app -d appdb
```
