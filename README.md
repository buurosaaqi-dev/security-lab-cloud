# Cloud Security & Bug Bounty Assessment Lab

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/buurosaaqi-dev/security-lab-cloud)

A pre-configured, cloud-native offensive security and vulnerability research environment running on **GitHub Codespaces**. Accessible from any browser with zero local storage requirements, gigabit datacenter network speed, and native AI agent tooling.

---

## Architecture & Integrated Toolchain

### 1. Interception & Web Testing
* **Burp Suite Community Edition** (Pre-installed with in-browser Web GUI via noVNC on port `6080` and HTTP Proxy on port `8080`).
* **mitmproxy** & **HTTPie** for CLI request tampering and automation.

### 2. Code Auditing & IDEs
* **JetBrains Gateway Compatibility**: Connect PyCharm Professional, CLion, or WebStorm remotely with 1-click.
* **JetBrains Qodana CLI**: Official JetBrains SAST engine for deep code auditing.
* **Semgrep**, **Bandit**, and **TruffleHog**: Static application security testing (SAST) and secret leak detection.

### 3. Reconnaissance & Asset Discovery
* **ProjectDiscovery Suite**: `nuclei`, `subfinder`, `httpx`, `katana`, `naabu`, `interactsh-client`.
* **ffuf**: High-speed web fuzzing and parameter discovery.
* **anew**: High-performance deduplication.

### 4. Cloud & Logic Flaws
* **LocalStack**: Local AWS cloud service emulation for cloud misconfiguration auditing.
* **Testmail**: Automated email inbox generation for authentication race condition testing.

---

## Quickstart Guide

### Step 1: Launch in GitHub Codespaces
1. Click the **[Open in GitHub Codespaces](https://codespaces.new/buurosaaqi-dev/security-lab-cloud)** badge above.
2. Select **4-core** or **8-core** machine (Free under GitHub Student Developer Pack).
3. Codespaces will build the environment in ~60 seconds with all tools ready.

### Step 2: Open Burp Suite GUI in your Browser
In the Codespace terminal, run:
```bash
./scripts/start-burp-web.sh
```
VS Code will automatically notify you that port `6080` is available. Click **Open in Browser** (or navigate to `http://localhost:6080/vnc.html`) to interact with the full Burp Suite desktop interface directly inside your Chrome/Firefox tab.

### Step 3: Connect JetBrains IDEs (PyCharm / WebStorm / CLion)
1. In your local JetBrains IDE or JetBrains Toolbox, open **JetBrains Gateway**.
2. Select **GitHub Codespaces**.
3. Choose your `buurosaaqi-dev/security-lab-cloud` Codespace.
4. Sign in with your **JetBrains Student Account** to unlock full Professional/Ultimate features.

### Step 4: Run Automated Target Recon
```bash
./scripts/recon.sh <target-domain.com>
```

---

## Security & Ethics
This repository and its tooling are intended strictly for authorized security assessments, defensive research, educational learning, and authorized bug bounty programs.
