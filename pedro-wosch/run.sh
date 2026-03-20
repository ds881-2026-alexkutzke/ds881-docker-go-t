#!/bin/sh
cd ..
docker build -t "kaironst/calculadora-go:1.0"  -f "./pedro-wosch/pedro-wosch.dockerfile" .
docker run -p 8080:8080 kaironst/calculadora-go:1.0

