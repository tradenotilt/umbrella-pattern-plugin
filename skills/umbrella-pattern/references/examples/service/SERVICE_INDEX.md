# SERVICE_INDEX.md — реестр сущностей Service

> Статус реестра: active · Автосоздан: 2026-07-27

> Выдержка из реестра, не полный набор: в примере приложен только `postgres.md`; сводка ниже относится к показанным строкам.

## Описание

Реестр всех services системы. Service = любой компонент, с которым
взаимодействует система: Docker-контейнер, CLI-инструмент, внешнее API,
LLM-провайдер, MCP-подключение.

## Self-hosted (Docker)

| Service | Статус | Приоритет | Lifecycle | Health-check |
|--------|--------|-----------|-----------|-------------|
| `postgres` | active | high | always up | `pg_isready` |
| `redis` | active | high | always up | `redis-cli ping` |
| `api-gateway` | active | med | on-demand | `curl localhost:8080/health` |

## CLI-инструменты

| Service | Статус | Lifecycle | Health-check |
|--------|--------|-----------|-------------|
| `gh` (GitHub CLI) | active | always up | `which gh` |
| `gcloud` | active | always up | `which gcloud` |

## Внешние API

| Service | Статус | Назначение |
|--------|--------|-----------|
| `stripe` | active | Платёжный провайдер |
| `sendgrid` | active | Email-рассылки |
| `slack` | active | Уведомления |

## Сводка

- 🟢 active: 8
- 🟡 draft: 0
- 🔴 deprecated: 0

## Правила

1. Service создаётся через creator-скилл (`service-mode`)
2. Каждый файл — один сервис
3. Self-hosted обязаны иметь port и health-check команду
4. On-demand помечаются тегом `on-demand`
5. Статусы: draft → active → deprecated
