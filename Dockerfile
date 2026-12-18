FROM golang:1.26-bookworm AS plugin-builder
RUN CGO_ENABLED=0 go install github.com/shadowsocks/v2ray-plugin@latest

FROM debian:sid

RUN set -ex\
    && apt update -y \
    && apt upgrade -y \
    && apt install -y wget unzip qrencode\
    && apt install -y shadowsocks-libev\
    && apt install -y nginx\
    && apt autoremove -y

COPY conf/ /conf
COPY entrypoint.sh /entrypoint.sh
COPY --from=plugin-builder /go/bin/v2ray-plugin /v2

RUN chmod +x /v2
RUN chmod +x /entrypoint.sh
CMD /entrypoint.sh
