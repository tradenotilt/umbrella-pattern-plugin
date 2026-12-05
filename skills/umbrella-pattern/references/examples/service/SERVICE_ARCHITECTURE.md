# SERVICE_ARCHITECTURE.md — контракты сущности Service

> Статус: active · Автосоздан: 2026-07-27

## Назначение

Service — описание любого внешнего или внутреннего компонента, с которым
взаимодействует система: Docker-контейнер, CLI, MCP, внешнее API, LLM.
Всё, к чему система обращается за пределы своего процесса — сервис.

## Структура

```
services/
  SERVICE_INDEX.md              ← реестр
  SERVICE_ARCHITECTURE.md       ← этот файл
  postgres.md                   ← конкретный сервис
  redis.md
  stripe.md
```

## Формат файла сервиса

```yaml
---
title: "<Имя сервиса>"
status: draft|active|deprecated
created: YYYY-MM-DD
tags: [docker|cli|mcp|external|llm|api]
kind: self-hosted|mcp|cli|external
---
```

**Обязательные поля в теле:**
- `Назначение` — зачем этот сервис
- `Параметры` — порт (для Docker), эндпоинт (для API)
- `Health-check` — команда проверки
- `Lifecycle` — always up / on-demand
- `Использование` — как к нему обращаться

## Категории

| Категория | kind | Примеры | Health-check |
|-----------|------|---------|-------------|
| Self-hosted (Docker) | `self-hosted` | postgres, redis | `curl localhost:PORT/health` |
| CLI-инструменты | `cli` | gh, gcloud | `which <name>` |
| MCP-подключения | `mcp` | google-drive, slack | зависит от протокола |
| Внешние API | `external` | stripe, sendgrid | косвенный / curl |

## Жизненный цикл

```
draft → active → deprecated
  ↑         |
  └─────────┘ (возврат невозможен)
```

## Контракты

1. Каждый файл — один сервис
2. Self-hosted обязаны иметь port и health-check
3. On-demand — помечать тегом `on-demand`
4. LLM-провайдеры — полноценные сервисы (не исключения)

## Принципы

1. Всё, к чему система обращается за свои пределы — сервис
2. Хост-инструменты (bash, ls, cat) — не сервисы
3. INDEX.md — единый источник правды
