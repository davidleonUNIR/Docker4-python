# Imagen base oficial de Python ligera
FROM python:3.12-slim

# Evitar bytecode y forzar logs directos (útil en contenedores)
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Crear usuario no-root por buenas prácticas
RUN useradd -m appuser

# Directorio de trabajo
WORKDIR /app

# Instalar dependencias del sistema mínimas (si hiciera falta compilar algo)
# RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*

# Copiar primero requirements para cachear capa de dependencias
COPY requirements.txt .

# Instalar dependencias de Python
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código de la app (después para maximizar cache de dependencias)
COPY . .

# Cambiar a usuario no-root
USER appuser

# Puerto lógico de la aplicación
EXPOSE 8000

# Comando de arranque con servidor de producción (gunicorn)
# -w 2 = 2 workers, -b 0.0.0.0:8000 = bind en el puerto 8000
CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:8000", "app:app"]
