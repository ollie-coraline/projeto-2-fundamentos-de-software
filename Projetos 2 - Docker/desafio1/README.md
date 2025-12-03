# Desafio 1 — Containers em Rede

## Objetivo
Criar dois containers que se comunicam via uma rede Docker customizada:
- Um servidor web Flask na porta 8080.
- Um cliente que faz requisições HTTP periódicas ao servidor.

## Arquitetura
- Rede Docker: `rede-desafio1`
- Container 1: `servidor-web` (Flask)
- Container 2: `cliente-curl` (script em loop com curl)

## Funcionamento
O servidor responde com um JSON contendo uma mensagem e timestamp.
O cliente faz uma requisição a cada 5 segundos e loga a resposta.

## Como executar

1. Criar a rede:
   ```bash
   docker network create rede-desafio1