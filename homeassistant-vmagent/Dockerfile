ARG BUILD_FROM=ghcr.io/hassio-addons/base:21.1.0
FROM ${BUILD_FROM}

ARG BUILD_ARCH
ARG BUILD_VERSION
ARG VMAGENT_VERSION=v1.157.0

LABEL \
    io.hass.arch="${BUILD_ARCH}" \
    io.hass.type="app" \
    io.hass.version=${BUILD_VERSION} \
    maintainer="Sebastian Elisa Pfeifer <sebastian+docker@sebastian-elisa-pfeifer.eu>" \
    org.opencontainers.image.authors="Sebastian Elisa Pfeifer <sebastian+docker@sebastian-elisa-pfeifer.eu>" \
    org.opencontainers.image.licenses="MIT" \
    org.opencontainers.image.version=${BUILD_VERSION}

COPY rootfs /
COPY --from=victoriametrics/vmagent:${VMAGENT_VERSION} /vmagent-prod /usr/bin/vmagent-prod
