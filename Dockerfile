FROM alpine:3.21

ARG HUGO_VERSION=0.157.0

# Install git, gh CLI, and runtime deps
RUN apk add --no-cache \
    git \
    github-cli \
    openssh-client \
    ca-certificates \
    libc6-compat \
    libstdc++ \
    curl \
    bash

# Install Hugo extended (pre-built binary)
RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "aarch64" ]; then ARCH="arm64"; elif [ "$ARCH" = "x86_64" ]; then ARCH="amd64"; fi && \
    curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-${ARCH}.tar.gz" \
    | tar -xz -C /usr/local/bin hugo && \
    chmod +x /usr/local/bin/hugo

WORKDIR /site

# Default git identity (override at runtime if needed)
ENV GIT_AUTHOR_NAME="pwningai"
ENV GIT_AUTHOR_EMAIL="hello@pwningai.com"
ENV GIT_COMMITTER_NAME="pwningai"
ENV GIT_COMMITTER_EMAIL="hello@pwningai.com"

ENTRYPOINT ["/bin/bash"]
