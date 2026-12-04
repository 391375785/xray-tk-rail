FROM ghcr.io/xtls/xray-core:latest AS builder
FROM alpine:latest
COPY --from=builder /usr/local/bin/xray /usr/local/bin/xray
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh /usr/local/bin/xray
USER root
EXPOSE 8080
CMD ["/entrypoint.sh"]
