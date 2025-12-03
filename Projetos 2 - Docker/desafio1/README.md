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
O Servidor e um programa em Python que fica esperando alguém chamar. Quando você acessa ele, ele manda de volta:
- Uma mensagem "Olá do servidor Flask!"
- A data e hora no momento do acesso

Ele roda na porta 8080, tipo uma "porta" que outros programas usam pra conversar com ele.

O Cliente é um script que fica fazendo chamadas pro servidor de 5 em 5 segundos. Tipo assim:
1. "Ei, servidor, tá aí?"
2. Servidor responde
3. Espera 5 segundos
4. Repete

É tipo um amigo chato que te manda mensagem a cada 5 minutos pra ver se você tá vivo.

Os Dockerfiles são as responsáveis por criar os containers:

Servidor
- Pegar uma imagem com Python
- Instalar o Flask (biblioteca do servidor)
- Copiar o código
- Dizer que usa a porta 8080
- Rodar o programa

Cliente:
- Pegar uma imagem leve (Alpine)
- Instalar o curl (pra fazer chamadas HTTP)
- Copiar o script
- Corrigir formatação (problema do Windows)
- Rodar o script em loop

Os dois containers estão na mesma rede Docker. Isso faz com que:
- O cliente consegue achar o servidor pelo nome `servidor-web`
- É tipo estarem na mesma "sala virtual" onde conseguem se ver e conversar

## Como executar

1. Criar a rede:
   ```bash
   docker network create rede-desafio1