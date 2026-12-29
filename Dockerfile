# Sobe a API pronta (gabarito/main.py) na porta 8000.
FROM python:3.15-slim
WORKDIR /app
COPY . .
RUN pip install --no-cache-dir . \
  && useradd --create-home app \
  && chown -R app /app
USER app
WORKDIR /app/gabarito
EXPOSE 8000
CMD ["fastapi", "run", "main.py", "--port", "8000"]
