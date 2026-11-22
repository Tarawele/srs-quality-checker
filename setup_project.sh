#!/bin/bash

# =================================================================
# 🚀 Скрипт создания структуры проекта SRS Quality Checker
# Идемпотентный: пропускает уже существующие файлы и папки
# =================================================================

set -e  # Прерывать при ошибке

# PROJECT_DIR="srs-quality-checker"

# Цвета для красивого вывода
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Функция создания директории (mkdir -p уже идемпотентен)
create_dir() {
    local dir="$1"
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        echo -e "${GREEN}[DIR CREATED]${NC}  $dir"
    else
        echo -e "${YELLOW}[DIR EXISTS]${NC}  $dir"
    fi
}

# Функция создания файла с содержимым (пропускает, если файл уже есть)
create_file() {
    local file="$1"
    local content="$2"
    if [ ! -f "$file" ]; then
        echo "$content" > "$file"
        echo -e "${GREEN}[FILE CREATED]${NC} $file"
    else
        echo -e "${YELLOW}[FILE EXISTS]${NC} $file"
    fi
}

echo -e "${BLUE}=== Начинаем создание структуры проекта ===${NC}"

# 1. Создаем корневую папку
# create_dir "$PROJECT_DIR"
cd "$PROJECT_DIR"

# 2. Создаем все директории
create_dir "app"
create_dir "app/services"
create_dir "app/templates"
create_dir "app/static"
create_dir "tests"
create_dir "docs"

# 3. Создаем файлы с содержимым

# --- Python-файлы ---
create_file "app/__init__.py" "# Flask app factory, DB initialization"

create_file "app/models.py" "# SQLAlchemy models (PostgreSQL tables)
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy()
"

create_file "app/routes.py" "# Flask routes (endpoints)
from flask import Blueprint

main_bp = Blueprint('main', __name__)

@main_bp.route('/')
def index():
    return 'SRS Quality Checker is running!'
"

create_file "app/services/__init__.py" ""

create_file "app/services/validator.py" "# The core logic (weak words, ID, criteria)
import re

WEAK_WORDS = ['быстро', 'удобно', 'простой', 'сложный', 'большой', 'маленький']
ID_PATTERN = re.compile(r'^REQ-\d{3}$')

def check_weak_words(text):
    return [w for w in WEAK_WORDS if w in text.lower()]

def validate_id(req_id):
    return bool(ID_PATTERN.match(req_id))

def validate_criteria(criteria):
    return criteria and len(criteria.strip()) >= 10
"

# --- HTML шаблоны ---
create_file "app/templates/base.html" "<!DOCTYPE html>
<html lang=\"ru\">
<head>
    <meta charset=\"UTF-8\">
    <title>{% block title %}SRS Quality Checker{% endblock %}</title>
    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\" rel=\"stylesheet\">
</head>
<body>
    <div class=\"container mt-5\">
        {% block content %}{% endblock %}
    </div>
</body>
</html>
"

create_file "app/templates/index.html" "{% extends 'base.html' %}
{% block content %}
<h1>SRS Quality Checker</h1>
<p>Загрузка формы валидации требований...</p>
{% endblock %}
"

# --- Тесты ---
create_file "tests/__init__.py" ""

create_file "tests/test_validator.py" "# Pytest files for the validator logic
from app.services.validator import check_weak_words, validate_id, validate_criteria

def test_weak_words():
    assert 'быстро' in check_weak_words('Система работает быстро')

def test_validate_id():
    assert validate_id('REQ-001') is True
    assert validate_id('123') is False

def test_validate_criteria():
    assert validate_criteria('Достаточно длинный текст критериев') is True
    assert validate_criteria('') is False
"

# --- Документация ---
create_file "docs/Vision_and_Scope.md" "# Vision and Scope Document: SRS Quality Checker
<!-- Вставьте сюда содержимое Vision and Scope документа -->
"

create_file "docs/SRS.md" "# SRS (Software Requirements Specification): SRS Quality Checker
<!-- Вставьте сюда содержимое SRS документа -->
"

create_file "docs/Database_Schema.md" "# Database Schema
<!-- Схема БД будет добавлена на следующем шаге -->
"

# --- Конфигурация и окружение ---
create_file ".env" "# Environment variables (DB credentials)
FLASK_APP=run.py
FLASK_ENV=development
DATABASE_URL=postgresql://user:password@localhost:5432/srs_checker
SECRET_KEY=change-me-in-production
"

create_file ".gitignore" "# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
venv/
env/
ENV/
.venv

# Environment
.env
.env.local

# IDE
.vscode/
.idea/
*.swp

# OS
.DS_Store
Thumbs.db

# Testing
.pytest_cache/
.coverage
htmlcov/

# Logs
*.log
"

create_file "config.py" "# App configuration (DB URI)
import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    SECRET_KEY = os.getenv('SECRET_KEY', 'dev-key')
    SQLALCHEMY_DATABASE_URI = os.getenv('DATABASE_URL', 'sqlite:///app.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
"

create_file "requirements.txt" "# Python dependencies
Flask==3.0.0
Flask-SQLAlchemy==3.1.1
psycopg2-binary==2.9.9
python-dotenv==1.0.0
pytest==7.4.3
gunicorn==21.2.0
"

create_file "run.py" "# Entry point to run the app
from app import create_app

app = create_app()

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
"

create_file "README.md" "# 🚀 SRS Quality Checker
Автоматизированный веб-валидатор требований для системных и бизнес-аналитиков.

📄 **Документация:**
- [Vision and Scope](docs/Vision_and_Scope.md)
- [SRS (IEEE 830)](docs/SRS.md)
- [Database Schema](docs/Database_Schema.md)

## Быстрый старт
\`\`\`bash
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
flask run
\`\`\`
"

# 4. Делаем .env и .gitignore скрытыми от git (если git уже инициализирован)
echo ""
echo -e "${BLUE}=== Структура успешно создана! ===${NC}"
# echo -e "${GREEN}Перейдите в папку:${NC} cd $PROJECT_DIR"
echo -e "${GREEN}Создайте виртуальное окружение:${NC} python3 -m venv venv"
echo -e "${GREEN}Активируйте:${NC} source venv/bin/activate"
echo -e "${GREEN}Установите зависимости:${NC} pip install -r requirements.txt"