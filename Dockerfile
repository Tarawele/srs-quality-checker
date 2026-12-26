# Используем лёгкую версию Python 3.11
FROM python:3.11-slim

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем и устанавливаем зависимости первыми (для кэширования слоя)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем код приложения
COPY . .

# Указываем переменные окружения для Flask
ENV FLASK_APP=app/__init__.py
ENV FLASK_ENV=development

# Открываем порт
EXPOSE 5000

# Запуск приложения
CMD ["flask", "run", "--host=0.0.0.0"]