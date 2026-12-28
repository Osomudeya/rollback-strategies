FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY page.html templates/page.html
ARG VERSION
COPY ${VERSION}.py app.py
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "--threads", "4", "--keep-alive", "0", "app:app"]
