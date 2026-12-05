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

## Шаг 6. Создай Creator (опционально)

Минимальный Creator — bash-скрипт:

```bash
#!/usr/bin/env bash
# creator-integration.sh — скаффолд новой integration
NAME=$1
DIR="integrations"
FILE="$DIR/$NAME.md"

if [ -f "$FILE" ]; then
  echo "❌ Integration $NAME already exists"
  exit 1
fi

cat > "$FILE" <<EOF
---
title: "$NAME"
status: draft
created: $(date +%Y-%m-%d)
tags: []
---

TODO: опиши интеграцию
EOF

echo "✅ Created $FILE"
echo "→ Зарегистрируй в INTEGRATIONS_INDEX.md"
```

Готово. Теперь у Integrations есть INDEX, ARCHITECTURE, файлы и Creator.
Следующая интеграция появится за 30 секунд.
