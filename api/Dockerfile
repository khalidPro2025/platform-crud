FROM python:3.11-slim

WORKDIR /app

# Copier requirements et installer les dépendances
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier l'application
COPY app.py .

# Script pour attendre la DB
COPY wait-for-db.sh .
RUN chmod +x wait-for-db.sh

# Lancer l'application après que la DB soit prête
CMD ["./wait-for-db.sh", "db", "python", "app.py"]
