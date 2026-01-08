FROM golang:1.24

WORKDIR /app

COPY go.mod go.sum ./

ENV GOPROXY=direct

RUN for i in 1 2 3; do go mod download && break || sleep 5; done

COPY . .

RUN go build -o sprint-twelve .

CMD ["./sprint-twelve"]
