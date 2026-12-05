ARG VMAGENT_VERSION=v1.157.0
FROM victoriametrics/vmagent:${VMAGENT_VERSION} AS vma

FROM ghcr.io/hassio-addons/base:21.1.0

ARG BUILD_ARCH
ARG BUILD_DATE
ARG BUILD_DESCRIPTION
ARG BUILD_NAME
ARG BUILD_REF
ARG BUILD_REPOSITORY
ARG BUILD_VERSION
ARG VMAGENT_VERSION

LABEL \
  io.hass.arch="${BUILD_ARCH}" \
  io.hass.version=${BUILD_VERSION} \
  maintainer="Sebastian Elisa Pfeifer <sebastian+docker@sebastian-elisa-pfeifer.eu>" \
  org.opencontainers.image.authors="Sebastian Elisa Pfeifer <sebastian+docker@sebastian-elisa-pfeifer.eu>" \
  org.opencontainers.image.licenses="Apache" \
  org.opencontainers.image.title="${BUILD_NAME}" \
  org.opencontainers.image.description="${BUILD_DESCRIPTION}" \
  org.opencontainers.image.created=${BUILD_DATE} \
  org.opencontainers.image.revision=${BUILD_REF} \
  org.opencontainers.image.version=${BUILD_VERSION} \
  org.opencontainers.image.source="https://github.com/${BUILD_REPOSITORY}" \
  org.opencontainers.image.documentation="https://github.com/${BUILD_REPOSITORY}/blob/main/README.md"

RUN apk add --no-cache envsubst

COPY rootfs /
COPY --from=vma /vmagent-prod /usr/bin/vmagent-prod
