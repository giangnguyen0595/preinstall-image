#!/bin/bash
set -e

echo "Validating required tools..."

tools=(
  curl wget vim nano htop tree netstat tmux
  ping dig traceroute nc nmap
  git gcc make python3 pip3 node npm
  terraform ansible kubectl aws helm jq yq
  tcpdump openssl strace lsof
  docker docker-compose podman
)

missing=()

for cmd in "${tools[@]}"; do
  if ! command -v $cmd > /dev/null; then
    missing+=("$cmd")
  fi
done

if [ ${#missing[@]} -eq 0 ]; then
  echo "All required tools are installed."
else
  echo "The following tools are MISSING:"
  for cmd in "${missing[@]}"; do
    echo "   - $cmd"
  done
  exit 1
fi
