FROM python:3.9-slim
COPY daksh.py /app/daksh.py
CMD ["python", "/app/daksh.py"]
