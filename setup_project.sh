#!/bin/bash

# Создание структуры директорий
mkdir -p docs/ceremonies
mkdir -p app/templates
mkdir -p tests
mkdir -p nginx

# Создание файлов документации
touch docs/project_documentation.md
touch docs/backlog.md
touch docs/vision_scope.md
touch docs/glossary.md
touch docs/bpmn_as_is.png
touch docs/bpmn_to_be.png
touch docs/srs_v1.md
touch docs/user_journey_map.png
touch docs/validation_rules.md
touch docs/weak_words_dictionary.txt
touch docs/uml_sequence.png
touch docs/error_matrix.md
touch docs/er_diagram.png
touch docs/data_dictionary.md
touch docs/traceability_matrix.md

# Создание файлов церемоний
touch docs/ceremonies/sprint_planning_sprint_1.md
touch docs/ceremonies/sprint_planning_sprint_2.md
touch docs/ceremonies/sprint_planning_sprint_3.md
touch docs/ceremonies/sprint_planning_sprint_4.md
touch docs/ceremonies/daily_self_check.md
touch docs/ceremonies/review_sprint_1.md
touch docs/ceremonies/review_sprint_2.md
touch docs/ceremonies/review_sprint_3.md
touch docs/ceremonies/review_sprint_4.md
touch docs/ceremonies/retro_sprint_1.md
touch docs/ceremonies/retro_sprint_2.md
touch docs/ceremonies/retro_sprint_3.md
touch docs/ceremonies/retro_sprint_4.md

# Создание файлов приложения
touch app/__init__.py
touch app/routes.py
touch app/validator.py
touch app/models.py
touch app/templates/index.html
touch app/templates/report.html

# Создание тестов
touch tests/test_routes.py
touch tests/test_validator.py

# Создание конфигурации nginx
touch nginx/nginx.conf

# Создание корневых файлов
touch docker-compose.yml
touch Dockerfile
touch .gitignore
touch README.md

echo "✅ Структура проекта успешно создана!"