#!/usr/bin/env bash
#
# init_structure.sh — создаёт структуру внутри текущей папки
# Запускать из корня srs-quality-checker
#
set -euo pipefail

# Защита: не запускать, если уже есть app/ или docs/ (чтобы не мешать)
if [ -d "app" ] || [ -d "docs" ]; then
  read -r -p "⚠️  Папки app/ или docs/ уже существуют. Продолжить? [y/N] " ans
  [[ "$ans" =~ ^[Yy]$ ]] || { echo "Отменено."; exit 1; }
fi

echo "📁 Создаю структуру в: $(pwd)"

# ── Папки ─────────────────────────────────────────────
mkdir -p docs/ceremonies app/templates tests nginx notes

# ── Документация ──────────────────────────────────────
touch docs/project_documentation.md \
      docs/backlog.md \
      docs/vision_scope.md \
      docs/glossary.md \
      docs/srs_v1.md \
      docs/validation_rules.md \
      docs/weak_words_dictionary.txt \
      docs/error_matrix.md \
      docs/data_dictionary.md \
      docs/traceability_matrix.md

# ── Placeholders для диаграмм ─────────────────────────
touch docs/bpmn_as_is.png \
      docs/bpmn_to_be.png \
      docs/user_journey_map.png \
      docs/uml_sequence.png \
      docs/er_diagram.png

# ── Церемонии ─────────────────────────────────────────
touch docs/ceremonies/sprint_planning_sprint_1.md \
      docs/ceremonies/sprint_planning_sprint_2.md \
      docs/ceremonies/sprint_planning_sprint_3.md \
      docs/ceremonies/sprint_planning_sprint_4.md \
      docs/ceremonies/daily_self_check.md \
      docs/ceremonies/review_sprint_1.md \
      docs/ceremonies/review_sprint_2.md \
      docs/ceremonies/review_sprint_3.md \
      docs/ceremonies/review_sprint_4.md \
      docs/ceremonies/retro_sprint_1.md \
      docs/ceremonies/retro_sprint_2.md \
      docs/ceremonies/retro_sprint_3.md \
      docs/ceremonies/retro_sprint_4.md

# ── Приложение ────────────────────────────────────────
touch app/__init__.py \
      app/routes.py \
      app/validator.py \
      app/models.py \
      app/templates/index.html \
      app/templates/report.html

# ── Тесты ─────────────────────────────────────────────
touch tests/test_routes.py \
      tests/test_validator.py

# ── Инфраструктура ────────────────────────────────────
touch nginx/nginx.conf \
      docker-compose.yml \
      Dockerfile \
      .gitignore \
      README.md

# ── Заметки ───────────────────────────────────────────
touch notes/interview_prep.md

echo "✅ Структура создана в $(pwd)"
