#!/bin/bash

IMAGE_NAME="calculadora-vini"
CONTAINER_NAME="calc-vini"


docker stop $CONTAINER_NAME 2>/dev/null
docker rm $CONTAINER_NAME 2>/dev/null

echo ">> Construindo a imagem..."
docker build -f joao.Dockerfile -t $IMAGE_NAME .

echo ">> Rodando o container..."
docker run -d \
  --name $CONTAINER_NAME \
  -p 8080:8080 \
  $IMAGE_NAME

echo ">> Aguardando inicialização..."
sleep 1

echo ">> Testando a API..."
curl -s -X POST http://localhost:8080/calcular \
  -H "Content-Type: application/json" \
  -d '{"operador": "multiplicacao", "op1": 7, "op2": 6}'

echo ""
echo ">> Tamanho da imagem:"
docker images $IMAGE_NAME