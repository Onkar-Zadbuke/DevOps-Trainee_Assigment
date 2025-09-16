
FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && \
    apt-get install -y --no-install-recommends fortune-mod cowsay && \
    rm -rf /var/lib/apt/lists/*
	
COPY . /app

RUN chmod +x /app/wisecow.sh

EXPOSE 4499

ENTRYPOINT ["./wisecow.sh"]
