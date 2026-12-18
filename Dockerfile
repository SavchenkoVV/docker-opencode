FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8

# 1. Eclipse Temurin JDKs (25 and 8)
ENV JAVA_HOME=/opt/java/openjdk-25
COPY --from=eclipse-temurin:25-jdk /opt/java/openjdk $JAVA_HOME
ENV JAVA_8_HOME=/opt/java/openjdk-8
COPY --from=eclipse-temurin:8-jdk /opt/java/openjdk $JAVA_8_HOME
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# 2. Tools, Python and utilities
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    gnupg \
    git \
    git-lfs \
    jq \
    ripgrep \
    fd-find \
    tree \
    unzip \
    zip \
    openssh-client \
    rsync \
    less \
    vim-tiny \
    nano \
    file \
    xxd \
    lsof \
    strace \
    htop \
    iproute2 \
    iputils-ping \
    dnsutils \
    netcat-openbsd \
    traceroute \
    mtr-tiny \
    tcpdump \
    gettext-base \
    locales \
    sudo \
    python3 \
    python3-pip \
    python3-venv \
    python-is-python3 \
    build-essential \
    && ln -s $(which fdfind) /usr/local/bin/fd \
    && git lfs install --system

# 3. Docker CLI, Buildx and Docker Compose
RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg \
    && chmod a+r /etc/apt/keyrings/docker.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu noble stable" > /etc/apt/sources.list.d/docker.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends docker-ce-cli docker-buildx-plugin docker-compose-plugin

# 4. yq (YAML processor)
RUN ARCH=$(dpkg --print-architecture) && \
    curl -fsSL "https://github.com/mikefarah/yq/releases/latest/download/yq_linux_${ARCH}" -o /usr/local/bin/yq \
    && chmod +x /usr/local/bin/yq

# 5. Node.js 22 LTS and OpenCode v2
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g @opencode/cli

# 6. Python package managers: uv and pipx
RUN curl -LsSf https://astral.sh/uv/install.sh | sh \
    && ln -s /root/.local/bin/uv /usr/local/bin/uv \
    && ln -s /root/.local/bin/uvx /usr/local/bin/uvx \
    && pipx install --system-site-packages pipx 2>/dev/null || true \
    && rm -rf /var/lib/apt/lists/*

# 7. Create opencode user (UID 1000)
RUN userdel -r ubuntu 2>/dev/null || true

# 8. Clear DOCKER_HOST to prevent Docker MCP from trying TCP connection
ENV DOCKER_HOST=

WORKDIR /workspace

ENTRYPOINT ["opencode"]