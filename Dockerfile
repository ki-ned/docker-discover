FROM debian:12

RUN apt-get update
RUN apt-get install -y python3 python3-pip
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY app/ /app/

RUN pip3 install --no-cache-dir --break-system-packages -r requirements.txt

CMD [ "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000" ]