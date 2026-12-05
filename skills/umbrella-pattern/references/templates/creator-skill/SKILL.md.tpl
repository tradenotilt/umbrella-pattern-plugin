---
name: creator
description: >-
  Creator для сущности %%EntityName%%. Создаёт, обновляет и управляет
  %%entity_name%% в системе. Используй этот скилл когда пользователь говорит
  «создай %%entity_name%%», «новый %%entity_name%%», «добавь %%entity_name%%»,
  «нужен %%entity_name%%», «спроектируй %%entity_name%%»,
  «зарегистрируй %%entity_name%%», «сделай %%entity_name%%»,
  «заведи %%entity_name%%», «хочу %%entity_name%%»,
  «напиши %%entity_name%%», «ещё один %%entity_name%%».
---

# creator — инструкция создания сущности %%EntityName%%

## Контекст

Ты создаёшь и управляешь сущностями %%EntityName%%.
Каждый %%entity_name%% — это отдельный `.md` файл в `%%entity_dir%%` (путь подставляется целиком, со слэшем на конце; второй слэш не добавляй).

Принцип: **один файл — одна сущность**.

## Basic info

`%%topic_dir%%` — папка документов зонтика, `%%entity_dir%%` — папка сущностей; оба пути подставляются целиком, со слэшем на конце.

| Параметр | Значение |
|----------|----------|
| INDEX | `%%topic_dir%%%%ENTITY_NAME_UPPER%%_INDEX.md` |
| ARCHITECTURE | `%%topic_dir%%%%ENTITY_NAME_UPPER%%_ARCHITECTURE.md` |
| Сущности | `%%entity_dir%%` |

## Алгоритм

### 1. Определи имя

Из запроса пользователя извлеки имя конкретной сущности.
Пример: «создай сервис postgres» → имя `postgres`.

### 2. Проверь дубликаты

Прочитай `%%topic_dir%%%%ENTITY_NAME_UPPER%%_INDEX.md`.
Прочитай `%%topic_dir%%%%ENTITY_NAME_UPPER%%_ARCHITECTURE.md` — обязательные поля и границы.
Если сущность с таким именем уже есть — скажи пользователю, не дублируй.

### 3. Создай файл

```yaml
---
title: "<Имя>"
status: draft
created: %%CREATION_DATE%%
tags: []
---

TODO: опиши %%entity_name%%
```

Сохрани как `%%entity_dir%%<slug>.md`

### 4. Проставь дату создания

В frontmatter новой сущности проставь `created: %%CREATION_DATE%%`,
подставив текущую дату создания этой сущности в формате `YYYY-MM-DD`.

### 5. Зарегистрируй в INDEX.md

Добавь строку в таблицу. Соблюдай формат.

### 6. Финал

Сообщи пользователю:
✅ %%EntityName%% `<имя>` создан. Файл: `%%entity_dir%%<slug>.md`
