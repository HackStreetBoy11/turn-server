FROM ubuntu:20.04

RUN apt-get update && apt-get install -y coturn

COPY turnserver.conf /etc/turnserver.conf

CMD ["turnserver", "-c", "/etc/turnserver.conf", "--no-cli"]
