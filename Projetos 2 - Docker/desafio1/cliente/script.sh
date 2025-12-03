#!/bin/bash
while true; do
    echo "$(date): Fazendo requisição para servidor..."
    curl -s http://servidor-web:8080/
    echo ""
    sleep 5
done