FROM python:3.11-slim
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt
RUN apt get gunicorn "URL"
EXPOSE 8000
RUN apt-get update && apt-get install -y gunicorn

CMD ["gunicorn", "--bind", "python", "manage.py"]



