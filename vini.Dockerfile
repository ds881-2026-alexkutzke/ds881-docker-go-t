# ── ESTÁGIO 1: compilação ─────────────────────────────────────
FROM golang:1.21-alpine AS builder

WORKDIR /app

# Copia só os arquivos de dependência primeiro (otimiza cache)
COPY go.mod go.sum ./
RUN go mod download

# Copia o restante e compila o binário estático
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o calculadora .

# ── ESTÁGIO 2: imagem final mínima ────────────────────────────
FROM scratch

COPY --from=builder /app/calculadora /calculadora

EXPOSE 8080
ENTRYPOINT ["/calculadora"]