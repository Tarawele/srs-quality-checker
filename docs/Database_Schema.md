# 🗄️ Database Schema: SRS Quality Checker
*(PostgreSQL 14+)*

## Обзор схемы

База данных состоит из двух связанных таблиц:
- **`requirements`** — хранит все требования, введенные пользователями (включая критерии приемки)
- **`validation_results`** — хранит результаты автоматической проверки каждого требования

---

## 📋 Таблица 1: `requirements`

Хранит исходные данные требований, введенные пользователями через веб-интерфейс.

| Колонка | Тип данных | Ограничения | Описание |
| :--- | :--- | :--- | :--- |
| `id` | `SERIAL` | `PRIMARY KEY` | Уникальный автоинкрементный идентификатор записи |
| `req_id` | `VARCHAR(10)` | `NOT NULL` | ID требования от пользователя (например, `REQ-001`) |
| `title` | `VARCHAR(255)` | `NOT NULL` | Краткое название требования |
| `description` | `TEXT` | `NOT NULL` | Полный текст описания требования |
| **`acceptance_criteria`** | **`TEXT`** | **`NOT NULL`** | **🎯 Критерии приемки, предоставленные пользователем** |
| `created_at` | `TIMESTAMP` | `DEFAULT CURRENT_TIMESTAMP` | Дата и время создания записи |

> 💡 **Важно:** Колонка `acceptance_criteria` хранит текст критериев приемки, который пользователь вводит в форме. Валидатор проверяет, что это поле не пустое и содержит минимум 10 символов.

### Пример данных:
```sql
SELECT * FROM requirements LIMIT 3;
```

| id | req_id | title | description | **acceptance_criteria** | created_at |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | REQ-001 | Быстрая загрузка | Система должна загружаться быстро | **Страница загружается менее чем за 2 секунды при 100 одновременных пользователях** | 2026-11-22 10:30:00 |
| 2 | REQ-002 | Удобный интерфейс | Интерфейс должен быть удобным | **Пользователь выполняет основную задачу не более чем за 3 клика** | 2026-11-22 10:35:00 |
| 3 | 123 | Невалидный ID | Тестовое требование | **Критерии приемки для тестового требования** | 2026-11-22 10:40:00 |

---

## 📋 Таблица 2: `validation_results`

Хранит результаты автоматической проверки требований. Каждая запись связана с одним требованием из таблицы `requirements`.

| Колонка | Тип данных | Ограничения | Описание |
| :--- | :--- | :--- | :--- |
| `id` | `SERIAL` | `PRIMARY KEY` | Уникальный автоинкрементный идентификатор результата проверки |
| `requirement_id` | `INTEGER` | `FOREIGN KEY → requirements.id` `NOT NULL` | Ссылка на требование, которое было проверено |
| `passed` | `BOOLEAN` | `NOT NULL` | `TRUE` если все проверки пройдены, `FALSE` если есть ошибки |
| `issues` | `JSONB` | `DEFAULT '{}'` | JSON-объект с найденными проблемами (например, `{"weak_words": ["fast"], "id_error": true}`) |
| `checked_at` | `TIMESTAMP` | `DEFAULT CURRENT_TIMESTAMP` | Дата и время выполнения проверки |

### Структура поля `issues` (JSONB):
```json
{
  "weak_words": ["быстро", "удобно"],
  "id_error": true,
  "id_error_message": "Неверный формат ID. Используйте шаблон REQ-XXX",
  "criteria_error": false,
  "criteria_error_message": null
}
```

### Пример данных:
```sql
SELECT * FROM validation_results LIMIT 3;
```

| id | requirement_id | passed | issues | checked_at |
| :--- | :--- | :--- | :--- | :--- |
| 1 | 1 | FALSE | `{"weak_words": ["быстро"], "id_error": false, "criteria_error": false}` | 2026-11-22 10:30:05 |
| 2 | 2 | FALSE | `{"weak_words": ["удобным"], "id_error": false, "criteria_error": false}` | 2026-11-22 10:35:10 |
| 3 | 3 | FALSE | `{"weak_words": [], "id_error": true, "criteria_error": false}` | 2026-11-22 10:40:15 |

---

## 🔗 Связи между таблицами

```
┌─────────────────────┐
│   requirements      │
├─────────────────────┤
│ id (PK)             │◄───────┐
│ req_id              │        │
│ title               │        │
│ description         │        │
│ acceptance_criteria │        │
│ created_at          │        │
└─────────────────────┘        │
                               │
                               │ 1:N (одно требование — много проверок)
                               │
┌─────────────────────────────┐│
│   validation_results        ││
├─────────────────────────────┤│
│ id (PK)                     ││
│ requirement_id (FK) ────────┘
│ passed                      │
│ issues (JSONB)              │
│ checked_at                  │
└─────────────────────────────┘
```

**Тип связи:** One-to-Many (1:N)
- Одно требование может иметь несколько результатов проверок (если пользователь повторно проверяет одно и то же требование)
- Каждый результат проверки принадлежит ровно одному требованию

---

## 🛠 SQL: Создание таблиц

```sql
-- Создание таблицы requirements
CREATE TABLE requirements (
    id SERIAL PRIMARY KEY,
    req_id VARCHAR(10) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    acceptance_criteria TEXT NOT NULL,  -- 🎯 Критерии приемки
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Создание таблицы validation_results
CREATE TABLE validation_results (
    id SERIAL PRIMARY KEY,
    requirement_id INTEGER NOT NULL,
    passed BOOLEAN NOT NULL,
    issues JSONB DEFAULT '{}',
    checked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Внешний ключ с каскадным удалением
    CONSTRAINT fk_requirement
        FOREIGN KEY (requirement_id)
        REFERENCES requirements(id)
        ON DELETE CASCADE
);

-- Индексы для ускорения запросов
CREATE INDEX idx_requirements_req_id ON requirements(req_id);
CREATE INDEX idx_requirements_created_at ON requirements(created_at);
CREATE INDEX idx_validation_results_requirement_id ON validation_results(requirement_id);
CREATE INDEX idx_validation_results_checked_at ON validation_results(checked_at);

-- GIN индекс для быстрого поиска по JSONB полю issues
CREATE INDEX idx_validation_results_issues ON validation_results USING GIN (issues);
```

---

## 📊 Примеры запросов

### 1. Получить все требования с их последней проверкой:
```sql
SELECT 
    r.req_id,
    r.title,
    r.description,
    r.acceptance_criteria,  -- 🎯 Показываем критерии приемки
    vr.passed,
    vr.issues,
    vr.checked_at
FROM requirements r
LEFT JOIN validation_results vr ON r.id = vr.requirement_id
WHERE vr.checked_at = (
    SELECT MAX(checked_at) 
    FROM validation_results 
    WHERE requirement_id = r.id
)
ORDER BY vr.checked_at DESC;
```

### 2. Найти все требования с "слабыми словами":
```sql
SELECT 
    r.req_id,
    r.title,
    r.acceptance_criteria,  -- 🎯 Показываем критерии приемки
    vr.issues->'weak_words' AS weak_words_found
FROM requirements r
JOIN validation_results vr ON r.id = vr.requirement_id
WHERE vr.issues @> '{"weak_words": []}' = false
  AND jsonb_array_length(vr.issues->'weak_words') > 0
ORDER BY vr.checked_at DESC;
```

### 3. Статистика по качеству требований:
```sql
SELECT 
    COUNT(*) AS total_requirements,
    COUNT(CASE WHEN vr.passed = TRUE THEN 1 END) AS passed_count,
    COUNT(CASE WHEN vr.passed = FALSE THEN 1 END) AS failed_count,
    ROUND(
        COUNT(CASE WHEN vr.passed = TRUE THEN 1 END)::NUMERIC / COUNT(*) * 100, 
        2
    ) AS pass_rate_percent
FROM requirements r
JOIN validation_results vr ON r.id = vr.requirement_id
WHERE vr.checked_at = (
    SELECT MAX(checked_at) 
    FROM validation_results 
    WHERE requirement_id = r.id
);
```

---

## 🎯 Почему именно такая схема?

### Преимущества использования PostgreSQL:
1. **JSONB** — идеален для хранения структуры `issues`, так как позволяет:
   - Гибко менять структуру ошибок без миграций
   - Быстро искать по содержимому (GIN индекс)
   - Извлекать отдельные поля через SQL-операторы

2. **Внешние ключи с CASCADE** — при удалении требования автоматически удаляются все связанные результаты проверок

3. **Индексы** — ускоряют типичные запросы:
   - Поиск по `req_id` (пользователь часто ищет конкретное требование)
   - Сортировка по дате (история проверок)
   - Поиск по JSONB (аналитика по типам ошибок)

### Альтернативы, которые мы НЕ выбрали:
- ❌ **SQLite** — не поддерживает JSONB и менее производителен при конкурентной нагрузке
- ❌ **Отдельные колонки для каждой ошибки** — потребует миграций при добавлении новых типов проверок
- ❌ **NoSQL (MongoDB)** — избыточен для структурированных данных с четкими связями

---

## 📝 Примечания для разработчика

1. **Миграции:** Используйте Alembic или Flask-Migrate для управления схемой в продакшене
2. **Бэкапы:** Настройте автоматический бэкап PostgreSQL через `pg_dump`
3. **Безопасность:** Храните credentials в `.env`, не коммитьте в git
4. **Мониторинг:** Отслеживайте размер таблицы `validation_results` — при росте более 1M записей рассмотрите архивацию старых данных

---

**Версия документа:** 1.1  
**Дата обновления:** 22 ноября 2026  
**Автор:** Траоре (Системный аналитик)