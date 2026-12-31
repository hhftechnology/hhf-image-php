FROM php:8.6-cli-alpine@sha256:f8de47c5fe9444c5f58d92e16955465c31a6fe7667e0324eaf6d72ac8e54905a
USER root
RUN set -eux; addgroup -g 1000 hhf; adduser -D -H -u 1000 -G hhf -s /sbin/nologin hhf; mkdir -p /home/hhf /work; chown 1000:1000 /home/hhf /work; chmod 0755 /home/hhf /work
COPY hhf-security.ini /usr/local/etc/php/conf.d/zz-hhf-security.ini
ENV HOME=/home/hhf
WORKDIR /work
USER 1000:1000
CMD ["php","-a"]
LABEL org.opencontainers.image.vendor="HHF Technology" org.opencontainers.image.title="HHF independent Rootless PHP CLI with production-safe defaults"
