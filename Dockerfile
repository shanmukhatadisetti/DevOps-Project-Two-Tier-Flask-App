FROM python:3.9
WORKDIR /opt/server
RUN apt-get update && apt-get install -y \
    gcc \
    default-libmysqlclient-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*
ENV MYSQL_HOST=mysql-db \
    MYSQL_USER=flaskuser \
    MYSQL_PASSWORD=flaskpass \
    MYSQL_DB=flaskdb
COPY requirement.txt .
RUN pip3 install --no-cache-dir -r requirement.txt 
COPY app.py .
COPY templates/ ./templates/
COPY message.sql .
EXPOSE 5000
CMD ["python", "app.py"]
