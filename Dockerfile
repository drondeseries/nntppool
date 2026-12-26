FROM golang:1.25.1-alpine AS build

ARG VERSION=dev
WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags "-s -w" -o /out/nntppool-speedtest ./cmd/speedtest

FROM gcr.io/distroless/static-debian12:nonroot
ARG VERSION=dev
LABEL org.opencontainers.image.title="nntppool speedtest" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.description="Command-line NNTP pool speed test"
COPY --from=build /out/nntppool-speedtest /usr/local/bin/nntppool-speedtest
ENTRYPOINT ["/usr/local/bin/nntppool-speedtest"]
