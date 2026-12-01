FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    curl \
    libgmp10 \
    zlib1g \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# simplex-chat: pinned binary + SHA-256 per architecture.
# When bumping SIMPLEX_VERSION, refresh hashes from the upstream release page:
# https://github.com/simplex-chat/simplex-chat/releases
ARG SIMPLEX_VERSION=v7.1.5
# Container hotfix suffix. Empty by default so the image version == the SimpleX
# version. Set for a container-only re-release (SimpleX unchanged), e.g.
# --build-arg IMAGE_REVISION=-1  -> image version v6.5.6-1
ARG IMAGE_REVISION=

LABEL org.opencontainers.image.title="simplex-websocket-bridge" \
      org.opencontainers.image.description="SimpleX Chat terminal client in headless bot mode, exposed over WebSocket" \
      org.opencontainers.image.source="https://github.com/lundog/simplex-websocket-bridge-docker" \
      org.opencontainers.image.url="https://github.com/lundog/simplex-websocket-bridge-docker" \
      org.opencontainers.image.licenses="MIT AND AGPL-3.0-only" \
      org.opencontainers.image.version="${SIMPLEX_VERSION}${IMAGE_REVISION}"

ARG SIMPLEX_SHA256_X86_64=85a7ef602f208206103d8c072adb37b575ecc68b42fe68dad8c97afc3e510bf5
ARG SIMPLEX_SHA256_AARCH64=6e1fc12fbfd819e05de872fe29472f6be6553c4ee7ee223e4a1ed8bedf5038a0
ARG TARGETARCH
RUN case "$TARGETARCH" in \
    amd64) SIMPLEX_ARCH="x86_64"; SIMPLEX_SHA256="${SIMPLEX_SHA256_X86_64}" ;; \
    arm64) SIMPLEX_ARCH="aarch64"; SIMPLEX_SHA256="${SIMPLEX_SHA256_AARCH64}" ;; \
    *) echo "Unsupported architecture: $TARGETARCH" && exit 1 ;; \
  esac && \
  curl -L -o /usr/local/bin/simplex-chat \
    "https://github.com/simplex-chat/simplex-chat/releases/download/${SIMPLEX_VERSION}/simplex-chat-ubuntu-22_04-${SIMPLEX_ARCH}" && \
  echo "${SIMPLEX_SHA256} /usr/local/bin/simplex-chat" | sha256sum -c - && \
  chmod +x /usr/local/bin/simplex-chat

# websocat: pinned binary + SHA-256 per architecture.
# When bumping WEBSOCAT_VERSION, refresh hashes from the upstream release page:
# https://github.com/vi/websocat/releases
ARG WEBSOCAT_VERSION=v1.14.2
ARG WEBSOCAT_SHA256_X86_64=cd26f92cb507f620e2d54fe6e126f4dc191f3eee90f2b53bccf07eac0645ec84
ARG WEBSOCAT_SHA256_AARCH64=cdd6b0bee24c81c537cb9ef257b433625355e0bbe002235f8df1e70acbd2c1dd
ARG TARGETARCH
RUN case "$TARGETARCH" in \
    amd64) WEBSOCAT_ARCH="x86_64"; WEBSOCAT_SHA256="${WEBSOCAT_SHA256_X86_64}" ;; \
    arm64) WEBSOCAT_ARCH="aarch64"; WEBSOCAT_SHA256="${WEBSOCAT_SHA256_AARCH64}" ;; \
    *) echo "Unsupported architecture: $TARGETARCH" && exit 1 ;; \
  esac && \
  curl -L -o /usr/local/bin/websocat \
    "https://github.com/vi/websocat/releases/download/${WEBSOCAT_VERSION}/websocat.${WEBSOCAT_ARCH}-unknown-linux-musl" && \
  echo "${WEBSOCAT_SHA256} /usr/local/bin/websocat" | sha256sum -c - && \
  chmod +x /usr/local/bin/websocat

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENV HOME=/data
WORKDIR /data

EXPOSE 5225

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
