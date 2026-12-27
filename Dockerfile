FROM golang:1.19.0-alpine3.16@sha256:0eb08c89ab1b0c638a9fe2780f7ae3ab18f6ecda2c76b908e09eb8073912045d as rdslogs

ENV GOPATH=/go

# hadolint ignore=DL3018
RUN mkdir -p /go/src/github.com/razorpay/rdslogs && \
    apk add --no-cache git

WORKDIR /go/src/github.com/razorpay/rdslogs/

COPY go.mod go.sum /go/src/github.com/razorpay/rdslogs/

RUN go mod download

COPY . /go/src/github.com/razorpay/rdslogs/

RUN CGO_ENABLED=0 GOOS=linux go build -ldflags "-w -s" -o rdslogs main.go


FROM golang:1.19.0-alpine3.16@sha256:0eb08c89ab1b0c638a9fe2780f7ae3ab18f6ecda2c76b908e09eb8073912045d

WORKDIR /app

COPY --from=rdslogs /go/src/github.com/razorpay/rdslogs/rdslogs rdslogs

ENTRYPOINT ["/app/rdslogs"]
