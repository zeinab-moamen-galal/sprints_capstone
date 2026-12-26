FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
RUN python scripts/eda.py && python scripts/train_pytorch.py && python scripts/nlp_pipeline.py
EXPOSE 8000
CMD ["python","scripts/api.py"]
