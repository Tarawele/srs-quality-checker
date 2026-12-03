# PRODUCT BACKLOG: SRS Quality Checker

## 📁 Эпик E1: Инфраструктура и окружение
### PBI-01: Настройка инфраструктуры проекта (1 час, Must)

## 📁 Эпик E2: Интерфейс ввода требований
### PBI-02: Интерфейс для ввода текста требований (4 часа, Must, зависит от PBI-01)
### PBI-03: Прием текста требований на backend (2 часа, Must, зависит от PBI-02)

## 📁 Эпик E3: Ядро валидации
### PBI-04: Проверка формата ID требований (3 часа, Must, зависит от PBI-03)
### PBI-05: Поиск слабых слов в тексте (3 часа, Must, зависит от PBI-04)

## 📁 Эпик E4: Отчетность и хранение
### PBI-06: Отображение отчета с ошибками (4 часа, Must, зависит от PBI-04, PBI-05)
### PBI-07: Сохранение результатов в PostgreSQL (3 часа, Should, зависит от PBI-06)
### PBI-01: Настройка инфраструктуры проекта

**Эпик:** E1 (Инфраструктура и окружение)  
**Тип:** Enabler (Техническая задача)  
**Приоритет:** 🔴 Must  
**Оценка:** 1 час  
**Зависимости:** — (нет зависимостей, это первая задача)

**User Story:**
As a Developer,  
I want to set up the project environment and Docker,  
so that I can start writing code in a consistent and reproducible way.

**Definition of Ready (DoR):**
- [ ] Понятно, какие папки нужно создать
- [ ] Есть понимание, как настроить Docker для Flask + PostgreSQL

**Definition of Done (DoD):**
- [ ] Созданы папки: `docs/`, `app/`, `tests/`, `nginx/`
- [ ] Создан файл `.gitignore` для Python, Docker, IDE
- [ ] Создан файл `docker-compose.yml` с сервисами Flask и PostgreSQL
- [ ] Команда `docker-compose up` успешно поднимает контейнеры
- [ ] Изменения закоммичены и запушены в `main`

**Tasks:**
- [ ] Task 1: Создать структуру папок (`docs/`, `app/`, `tests/`, `nginx/`) — 15 мин
- [ ] Task 2: Создать `.gitignore` с правилами для Python, Docker, IDE — 10 мин
- [ ] Task 3: Написать `docker-compose.yml` с Flask и PostgreSQL — 25 мин
- [ ] Task 4: Проверить, что `docker-compose up` работает — 10 мин

### PBI-02: Интерфейс для ввода текста требований

**Эпик:** E2 (Интерфейс ввода требований)  
**Тип:** User Story  
**Приоритет:** 🔴 Must  
**Оценка:** 4 часа  
**Зависимости:** PBI-01 (инфраструктура должна быть готова)

**User Story:**
As an IT Analyst,  
I want to see an empty form where I can paste the requirements text,  
so that I can start checking the quality of my SRS document.

**Definition of Ready (DoR):**
- [ ] PBI-01 завершена (инфраструктура готова)
- [ ] Понятно, как должна выглядеть форма (простое текстовое поле + кнопка)

**Definition of Done (DoD):**
- [ ] Создан HTML-файл `app/templates/index.html` с формой
- [ ] Форма содержит текстовое поле и кнопку "Check Requirements"
- [ ] Создан Flask-роут `GET /` для отображения формы
- [ ] Форма отображается в браузере при запуске `docker-compose up`

**Use Case (UC-01):**
**Actor:** IT Analyst  
**Preconditions:** User opens the main interface and sees the empty form

**Main Flow:**
1. User pastes text requirement in the form
2. User clicks on the button "Check Requirements"
3. System sends the text to the backend API

**Alternative Flows:**
1a. If the form is empty, system shows "Enter text requirement"
1b. If the text contains more than 10,000 symbols, system shows "Please divide the text into smaller parts"

**Tasks:**
- [ ] Task 1: Создать `app/templates/index.html` с формой (HTML5 + CSS3) — 1 час
- [ ] Task 2: Создать Flask-роут `GET /` для отображения формы — 30 мин
- [ ] Task 3: Добавить валидацию на фронтенде (проверка пустого поля и лимита 10,000 символов) — 1 час
- [ ] Task 4: Создать JavaScript для отправки данных на backend (POST запрос) — 1.5 часа

### PBI-03: Прием текста требований на backend

**Эпик:** E2 (Интерфейс ввода требований)  
**Тип:** User Story  
**Приоритет:** 🔴 Must  
**Оценка:** 2 часа  
**Зависимости:** PBI-02 (форма должна быть готова)

**User Story:**
As a Developer,  
I want to receive the requirements text from the frontend,  
so that I can pass it to the validation engine.

**Definition of Ready (DoR):**
- [ ] PBI-02 завершена (форма отправляет данные)
- [ ] Понятно, в каком формате frontend отправляет данные (JSON)

**Definition of Done (DoD):**
- [ ] Создан Flask-роут `POST /api/validate`
- [ ] Роут принимает JSON с полем `text`
- [ ] Роут возвращает JSON с подтверждением получения (пока без валидации)
- [ ] Написан unit-тест для этого роута

**Tasks:**
- [ ] Task 1: Создать Flask-роут `POST /api/validate` — 1 час
- [ ] Task 2: Написать unit-тест для роута (отправка JSON, проверка ответа) — 1 час

## 📁 Эпик E3: Ядро валидации

### PBI-04: Проверка формата ID требований

**Тип:** User Story  
**Приоритет:** 🔴 Must  
**Оценка:** 3 часа  
**Зависимости:** PBI-03 (backend должен принимать текст)

**User Story:**
As an IT Analyst,  
I want the system to automatically find incorrect ID formats (e.g., REQ-XXX),  
so that I can fix them before passing the document to developers.

**Definition of Ready (DoR):**
- [ ] PBI-03 завершена (backend принимает текст)
- [ ] Написан документ `docs/validation_rules.md` с regex для ID

**Definition of Done (DoD):**
- [ ] Написана Python-функция `validate_id_format(text)` с regex
- [ ] Функция возвращает список найденных ошибок
- [ ] Написаны unit-тесты (валидный ID, невалидный ID, пустая строка)
- [ ] Покрытие тестами > 90%

**Tasks:**
- [ ] Task 1: Написать документ `docs/validation_rules.md` с regex `\b(REQ|FR|NFR)-\d{3}\b` — 30 мин
- [ ] Task 2: Написать функцию `validate_id_format(text)` в `app/validator.py` — 1.5 часа
- [ ] Task 3: Написать unit-тесты в `tests/test_validator.py` — 1 час

---

### PBI-05: Поиск слабых слов в тексте

**Тип:** User Story  
**Приоритет:** 🔴 Must  
**Оценка:** 3 часа  
**Зависимости:** PBI-04 (проверка ID должна быть готова)

**User Story:**
As an IT Analyst,  
I want the system to find weak words (e.g., "fast", "convenient") in the text,  
so that I can replace them with measurable criteria.

**Definition of Ready (DoR):**
- [ ] PBI-04 завершена
- [ ] Создан файл `docs/weak_words_dictionary.txt` с ≥100 словами

**Definition of Done (DoD):**
- [ ] Написана Python-функция `find_weak_words(text, dictionary)`
- [ ] Функция возвращает список найденных слабых слов с их позициями
- [ ] Написаны unit-тесты (слово найдено, слово не найдено, регистр не важен)

**Tasks:**
- [ ] Task 1: Создать файл `docs/weak_words_dictionary.txt` с 100+ словами — 1 час
- [ ] Task 2: Написать функцию `find_weak_words(text, dictionary)` — 1.5 часа
- [ ] Task 3: Написать unit-тесты — 30 мин

## 📁 Эпик E4: Отчетность и хранение

### PBI-06: Отображение отчета с ошибками

**Тип:** User Story  
**Приоритет:** 🔴 Must  
**Оценка:** 4 часа  
**Зависимости:** PBI-04, PBI-05 (валидация должна быть готова)

**User Story:**
As an IT Analyst,  
I want to see an HTML report with highlighted errors,  
so that I can quickly understand what needs to be fixed in my SRS.

**Definition of Ready (DoR):**
- [ ] PBI-04 и PBI-05 завершены (валидация работает)
- [ ] Понятно, как должен выглядеть отчет (список ошибок с красной подсветкой)

**Definition of Done (DoD):**
- [ ] Создан HTML-шаблон `app/templates/report.html`
- [ ] Ошибки отображаются с красной подсветкой
- [ ] Отображается сводная статистика (количество ошибок)
- [ ] Отчет отображается в браузере после валидации

**Tasks:**
- [ ] Task 1: Создать HTML-шаблон `report.html` с Bootstrap — 2 часа
- [ ] Task 2: Создать Flask-роут `GET /report` для отображения отчета — 1 час
- [ ] Task 3: Добавить CSS для красной подсветки ошибок — 1 час

---

### PBI-07: Сохранение результатов в PostgreSQL

**Тип:** User Story  
**Приоритет:** 🟡 Should  
**Оценка:** 3 часа  
**Зависимости:** PBI-06 (отчет должен быть готов)

**User Story:**
As a Developer,  
I want to save the validation results to the database,  
so that the user can view the history of checks.

**Definition of Ready (DoR):**
- [ ] PBI-06 завершена (отчет работает)
- [ ] PostgreSQL поднимается через `docker-compose`

**Definition of Done (DoD):**
- [ ] Создана модель SQLAlchemy для хранения результатов
- [ ] После валидации результат сохраняется в БД
- [ ] Написан unit-тест для сохранения

**Tasks:**
- [ ] Task 1: Создать модель SQLAlchemy `ValidationResult` — 1.5 часа
- [ ] Task 2: Интегрировать сохранение в роут `POST /api/validate` — 1 час
- [ ] Task 3: Написать unit-тест — 30 мин