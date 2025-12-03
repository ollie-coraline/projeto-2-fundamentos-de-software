@echo off
echo === Teste de Persistencia de Dados ===
echo.
echo 1. Listando containers em execucao:
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo.
echo 2. Conectando ao banco e consultando dados:
echo    Usuarios cadastrados:
docker exec banco-desafio2 psql -U admin -d meubanco -c "SELECT * FROM usuarios;"
echo.
echo    Pedidos registrados:
docker exec banco-desafio2 psql -U admin -d meubanco -c "SELECT * FROM pedidos;"
echo.
echo 3. Informacoes do volume:
docker volume inspect desafio2_dados-postgres
echo.
echo 4. Para testar persistencia:
echo    - Execute: docker-compose down
echo    - Execute: docker-compose up -d
echo    - Os dados devem permanecer!
pause