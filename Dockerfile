# 1️⃣ Use a small, secure base image
FROM python:3.11-slim AS base

# 2️⃣ Set a working directory
WORKDIR /app

# 3️⃣ Install dependencies efficiently
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4️⃣ Copy only the app source code
COPY . .

# 5️⃣ Expose FastAPI port
EXPOSE 8000

# 6️⃣ Command to run FastAPI using Uvicorn
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
