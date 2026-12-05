# Quickstart — как добавить новую entity за 5 минут

> Пути к файлам плагина указаны от корня навыка (`skills/umbrella-pattern/`).

Допустим, у вас в проекте появились «Интеграции» (Integrations) —
внешние подключения к CRM, email-рассылкам, платежным системам.
Хотите организовать их через Umbrella Pattern.

## Шаг 1. Создай директорию

```
mkdir -p integrations/
```

## Шаг 2. Скопируй шаблон INDEX.md

Из `references/templates/INDEX.md.tpl` → `integrations/INTEGRATIONS_INDEX.md`

Замени плейсхолдеры:
- `%%ENTITY_NAME_UPPER%%` → `INTEGRATIONS`
- `%%EntityName%%` → `Integration`
- `%%entity_name%%` → `integration`
- `%%entity_dir%%` → `integrations/`
- `%%CREATION_DATE%%` → сегодня

## Шаг 3. Скопируй шаблон ARCHITECTURE.md

Из `references/templates/ARCHITECTURE.md.tpl` → `integrations/INTEGRATIONS_ARCHITECTURE.md`

Те же плейсхолдеры. Заполни секцию «Контракты» под свой тип entity.

## Шаг 4. Создай первую entity

```yaml
# integrations/crm.md
---
title: "CRM Integration"
status: active
created: 2026-07-27
tags: [crm, sales]
---

Подключение к CRM-системе через REST API.
- Endpoint: https://crm.example.com/api/v1
- Auth: API key в .env
```

## Шаг 5. Зарегистрируй в INDEX.md

Добавь строку в таблицу Active:

```
| [[integrations/crm\|CRM Integration]] | active | high | @team | crm, sales |
```

## Шаг 6. Создай обязательный Creator

Creator обязателен: создай `integrations/creator/SKILL.md` по шаблону
`references/templates/creator-skill/SKILL.md.tpl` (путь относительно `references/` —
`templates/creator-skill/SKILL.md.tpl`). Внутри зонтика это `creator/SKILL.md`.

Подставь `%%ENTITY_NAME_UPPER%%` → `INTEGRATIONS`, `%%EntityName%%` → `Integration`,
`%%entity_name%%` → `integration`, `%%topic_dir%%` → `integrations/`,
`%%entity_dir%%` → `integrations/`. Здесь документы зонтика и сущности лежат
в одной папке; если сущности вынесены в подпапку, укажи её только в `%%entity_dir%%`.
Поле `created: %%CREATION_DATE%%` при каждом создании сущности заполняй её текущей датой.

Следующие интеграции создавай через этот Creator: он читает Index и Architecture,
проверяет дубликаты, создаёт файл сущности и регистрирует его в Index.
Bash-скрипт может быть только необязательным дополнением вне плагина;
обязательный `creator/SKILL.md` он не заменяет.

Готово. Теперь у Integrations есть INDEX, ARCHITECTURE, файлы и Creator.
Следующая интеграция появится за 30 секунд.
