FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV GOPATH=/go
ENV PATH=$GOPATH/bin:/usr/local/go/bin:$PATH

# Install core system packages, desktop VNC for Burp GUI, Java 21, and Go
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    build-essential \
    python3 \
    python3-pip \
    python3-venv \
    golang-go \
    openjdk-21-jdk \
    openjdk-21-jre \
    jq \
    nmap \
    net-tools \
    unzip \
    xvfb \
    x11vnc \
    fluxbox \
    novnc \
    websockify \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install JetBrains Qodana CLI (Official JetBrains Security & Code Inspection Engine)
RUN curl -fsSL https://jb.gg/qodana-cli/install | bash

# Download Burp Suite Community Edition JAR
RUN mkdir -p /opt/burp && \
    wget -q -O /opt/burp/burpsuite_community.jar "https://portswigger.net/burp/releases/download?product=community&version=2024.9.4&type=jar" || true

# Install ProjectDiscovery Tools and Fuzzing Tools via Go
RUN mkdir -p /go/bin && \
    go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest && \
    go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest && \
    go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest && \
    go install -v github.com/projectdiscovery/katana/cmd/katana@latest && \
    go install -v github.com/projectdiscovery/naabu/v2/cmd/naabu@latest && \
    go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest && \
    go install -v github.com/ffuf/ffuf/v2@latest && \
    go install -v github.com/tomnomnom/anew@latest

# Install Python Security & SAST Tools
RUN python3 -m pip install --break-system-packages --no-cache-dir \
    semgrep \
    bandit \
    localstack \
    awscli-local \
    testmail \
    httpie

# Install TruffleHog (Secret Scanner)
RUN curl -sSfL https://raw.githubusercontent.com/trufflesecurity/trufflehog/main/scripts/install.sh | sh -s -- -b /usr/local/bin

# Set up environment variables
ENV PATH="/go/bin:${PATH}"

# Expose Web Desktop (noVNC for Burp Suite GUI) and Burp Proxy
EXPOSE 6080 8080 4566
