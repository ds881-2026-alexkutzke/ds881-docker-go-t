FROM golang:alpine AS build

WORKDIR /root

COPY  . .
RUN go mod download
RUN go get calculadora-api
#CGO_ENABLED=0 faz com que o binário não dependa das bibliotecas c ausentes no container scratch
# -dflags -w -s omite informações redundantes fora de contextos de desenvolvimento
RUN CGO_ENABLED=0  go build -ldflags "-w -s" -o main

RUN apk add upx binutils

#remove mais símbolos de debug do binário
RUN strip main

#comprime o executável (afeta performance)
RUN upx -9 main

FROM scratch AS runtime
COPY --from=build /root/main .
ENTRYPOINT [ "./main" ]
