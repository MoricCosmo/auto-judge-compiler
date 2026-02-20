FROM debian:trixie

ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=en_US.UTF-8 LANGUAGE=en_US:en LC_ALL=en_US.UTF-8
ENV PATH="/root/.cargo/bin:/usr/local/go/bin:${PATH}"

# Install all base packages at once
RUN apt-get update && apt-get install -y \
    gcc-13 g++-13 \
    clang-18 \
    python3 python3-venv \
    openjdk-21-jdk \
    php-common libapache2-mod-php php-cli \
    nodejs npm \
    ruby-full \
    git curl make cmake \
    build-essential \
    ca-certificates \
    locales \
    libcap-dev \
    wget gnupg \
    && rm -rf /var/lib/apt/lists/*

# Generate locale
RUN echo "en_US.UTF-8 UTF-8" > /etc/locale.gen && locale-gen

# Install Rust (official)
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y

# Install Kotlin (SDKMAN)
ENV SDKMAN_DIR="/root/.sdkman"
RUN curl -s "https://get.sdkman.io?ci=true" | bash
RUN bash -c "source /${SDKMAN_DIR}/bin/sdkman-init.sh && sdk install kotlin 2.3.10"

# Install TypeScript (npm)
RUN npm i -g "typescript@5.9.3"

# Install .NET (Debian 13 repo)
RUN apt-get update && apt-get install -y mono-complete

# Install Go
RUN curl -L https://go.dev/dl/go1.25.7.linux-amd64.tar.gz | tar -C /usr/local -xz

RUN set -xe && \
    apt-get update && \
    apt-get install -y --no-install-recommends locales && \
    rm -rf /var/lib/apt/lists/* && \
    echo "en_US.UTF-8 UTF-8" > /etc/locale.gen && \
    locale-gen
ENV LANG=en_US.UTF-8 LANGUAGE=en_US:en LC_ALL=en_US.UTF-8

# Install isolate (used by Judge0)
RUN set -xe && \
    apt-get update && \
    apt-get install -y --no-install-recommends git libcap-dev && \
    rm -rf /var/lib/apt/lists/* && \
    git clone https://github.com/judge0/isolate.git /tmp/isolate && \
    cd /tmp/isolate && \
    git checkout ad39cc4d0fbb577fb545910095c9da5ef8fc9a1a && \
    make -j$(nproc) install && \
    rm -rf /tmp/*

ENV BOX_ROOT=/var/local/lib/isolate


LABEL maintainer="Herman Zvonimir Došilović <hermanz.dosilovic@gmail.com>"
LABEL version="1.4.0"