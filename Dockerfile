# ========== Rasmiy Python slim image ==========
FROM python:3.11-slim

# Ishchi katalog
WORKDIR /app

# System bog‘liqliklari (aiohttp uchun kerak bo‘lishi mumkin)
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libffi-dev \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Python bog‘liqliklarini o‘rnatish
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Kodlarni konteynerga ko‘chirish
COPY . .

# Muhit o‘zgaruvchilari (Railway avtomatik beradi)
ENV PORT=8080 \
    PYTHONUNBUFFERED=1

# Botni ishga tushirish
CMD ["python", "-m", "aiogram", "run_polling", "bot.py"]
# Yoki agar fayl nomi boshqacha bo‘lsa (masalan main.py):
# CMD ["python", "main.py"]

# Agar yuqoridagi usul ishlamasa, quyidagini ishlatishingiz mumkin:
# CMD gunicorn -k uvicorn.workers.UvicornWorker main:app --bind 0.0.0.0:$PORT