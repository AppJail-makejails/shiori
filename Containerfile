ARG FREEBSD_RELEASE

FROM ghcr.io/appjail-makejails/core:${FREEBSD_RELEASE}

ARG NO_PKGCLEAN

LABEL org.opencontainers.image.title="Shiori" \
    org.opencontainers.image.description="Simple bookmark manager built with Go" \
    org.opencontainers.image.source="https://github.com/AppJail-makejails/shiori" \
    org.opencontainers.image.url="https://github.com/AppJail-makejails/shiori" \
    org.opencontainers.image.vendor="DtxdF" \
    org.opencontainers.image.authors="Jesús Daniel Colmenares Oviedo <dtxdf@disroot.org>"

RUN set -xe; \
    \
    pkg update; \
    pkg install -U shiori; \
    \
    if [ -z "${NO_PKGCLEAN}" ]; then \
        pkg clean -a; \
        rm -rf /var/cache/pkg/*; \
    fi; \
    rm -rf /var/db/pkg/repos/*

ENV SHIORI_HTTP_PORT=8080
ENV SHIORI_DIR=/var/db/shiori

WORKDIR ${SHIORI_DIR}

COPY entrypoint.sh /

RUN chmod +x /entrypoint.sh

EXPOSE ${SHIORI_HTTP_PORT}

VOLUME ["${SHIORI_DIR}"]

ENTRYPOINT ["/entrypoint.sh"]
