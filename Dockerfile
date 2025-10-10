FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
ENV DJANGO_SETTINGS_MODULE=giftexchanger.settings.prod

WORKDIR /app

COPY requirements.txt .
RUN pip install --upgrade pip --no-cache-dir \
    && pip install --no-cache-dir -r requirements.txt

COPY . .

RUN python manage.py collectstatic --no-input
RUN python manage.py migrate

EXPOSE 8000

CMD ["gunicorn", "giftexchanger.wsgi:application", "--bind", "0.0.0.0:8000", "--workers", "2"]
