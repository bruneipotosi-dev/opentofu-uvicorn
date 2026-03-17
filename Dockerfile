# 1. Usa Python 3.11 versione leggera
FROM python:3.11-slim

# 2. Crea la cartella dove starà il codice nel container
WORKDIR /app

# 3. Copia il file delle librerie e installale
# Nota: andiamo a prendere requirements.txt dentro la sottocartella app
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copia tutto il resto del codice della cartella app
COPY app/ .

# 5. Comando per avviare il server
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]