from flask import Blueprint, jsonify
from sqlalchemy import text          # ✅ Добавляем импорт
from app import db

main = Blueprint('main', __name__)

@main.route('/')
def health_check():
    """Проверка работоспособности приложения."""
    return jsonify({
        "status": "ok",
        "message": "SRS Quality Checker is running",
        "version": "1.0"
    }), 200

@main.route('/db-check')
def db_check():
    """Проверка соединения с базой данных."""
    try:
        db.session.execute(text('SELECT 1'))  # ✅ Оборачиваем в text()
        return jsonify({"database": "connected", "status": "ok"}), 200
    except Exception as e:
        return jsonify({"database": "error", "error": str(e)}), 500