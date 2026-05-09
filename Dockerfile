FROM python:3.10-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# Dockerfile-ın son sətrini belə yoxla:
CMD ["gunicorn", "core.wsgi:application", "--bind", "0.0.0.0:8000"]