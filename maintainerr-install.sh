cd ~ && mkdir -p ~/dockers/maintainerr/ && echo '---
version: '3'

services:
    maintainerr:
        image: ghcr.io/maintainerr/maintainerr:latest # or maintainerr/maintainerr:latest
        container_name: maintainerr
        user: 1000:1000
        volumes:
          - type: bind
            source: ./data
            target: /opt/data
        environment:
          - TZ=Europe/London
#      - DEBUG=true # uncomment to enable debug logs
        ports:
          - 6246:6246
        restart: unless-stopped' > ~/dockers/maintainerr/docker-compose.yml && cd ~/dockers/maintainerr && docker compose up -d
