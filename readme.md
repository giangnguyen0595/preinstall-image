# DevOps Tools Docker Image

A Docker image based on **Ubuntu 22.04** that comes pre-installed with essential

---

## Pre-installed Tools

### System Tools
- `curl`, `wget`, `vim`, `nano`, `htop`, `tree`, `net-tools`, `tmux`

### Networking Tools
- `iputils-ping` (`ping`), `dnsutils` (`dig`), `traceroute`, `netcat` (`nc`), `nmap`

### Development Tools
- `git`, `gcc`, `make`, `python3`, `pip3`, `nodejs`, `npm`

### DevOps Tools
- `terraform`, `ansible`, `kubectl`, `awscli`, `helm`, `jq`, `yq`

### Security & Debugging
- `tcpdump`, `openssl`, `strace`, `lsof`

### Containerization
- `docker`, `docker-compose`, `podman`

---

## Optimizations

- Multi-stage builds to exclude build-time dependencies
- `--no-install-recommends` to reduce image size
- Validation script (`validate.sh`) included to check all required tools

---

## How to Use the Image

### Build the Docker Image

```bash
docker build -t pre-install .
```


---

### Run the Image

```bash
docker run -it pre-install
```

---

## Tool Validation (`validate.sh`)

### Run manually inside the container:

```bash
validate.sh
```

You’ll see:
- Confirmation if all tools are present
- A list of missing tools (if anything is broken)

---

## How to Extend the Image

You can easily add your own tools or configurations by either:

---

### Option 1: Modify the Existing Dockerfile

```dockerfile
RUN apt-get update && apt-get install -y your-tool-name
```

Then rebuild the image:

```bash
docker build -t pre-install:custom .
```

---

### Option 2: Create a New Dockerfile That Inherits This Image

```dockerfile
FROM pre-install:latest
RUN apt-get update && apt-get install -y your-extra-tool
```

Then build it with:

```bash
docker build -t pre-install:extended .
```

---




