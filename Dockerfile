
FROM ubuntu:22.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive
# ENV TERRAFORM_VERSION=1.7.5
ENV TERRAFORM_VERSION=1.10.5
ENV KUBECTL_VERSION=1.28.7
ENV HELM_VERSION=3.14.2


RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl wget unzip gnupg ca-certificates lsb-release && \
    rm -rf /var/lib/apt/lists/*


RUN curl -fsSL https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip -o terraform.zip && \
    unzip terraform.zip && \
    mv terraform /usr/local/bin/terraform && \
    chmod +x /usr/local/bin/terraform && \
    rm terraform.zip


RUN curl -LO https://dl.k8s.io/release/v${KUBECTL_VERSION}/bin/linux/amd64/kubectl && \
    chmod +x kubectl && mv kubectl /usr/local/bin/kubectl


# RUN curl https://baltocdn.com/helm/signing.asc | gpg --dearmor -o /usr/share/keyrings/helm.gpg && \
#     echo "deb [signed-by=/usr/share/keyrings/helm.gpg] https://baltocdn.com/helm/stable/debian/ all main" > /etc/apt/sources.list.d/helm.list && \
#     apt-get update && apt-get install -y --no-install-recommends helm && \
#     rm -rf /var/lib/apt/lists/*
RUN wget https://get.helm.sh/helm-v${HELM_VERSION}-linux-amd64.tar.gz && \
    tar -zxvf helm-v${HELM_VERSION}-linux-amd64.tar.gz && \
    mv linux-amd64/helm /usr/local/bin/helm && \
    chmod +x /usr/local/bin/helm && \
    rm -rf helm-v${HELM_VERSION}-linux-amd64.tar.gz linux-amd64


RUN wget -qO /usr/local/bin/yq https://github.com/mikefarah/yq/releases/latest/download/yq_linux_amd64 && \
    chmod +x /usr/local/bin/yq



FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive


RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
    curl wget vim nano htop tree net-tools tmux \
    iputils-ping dnsutils traceroute netcat nmap \
    git gcc make python3 python3-pip nodejs npm \
    tcpdump openssl strace lsof \
    software-properties-common \
    apt-transport-https ca-certificates gnupg lsb-release \
    docker.io docker-compose podman \
    ansible jq && \
    pip3 install awscli && \
    apt-get clean && rm -rf /var/lib/apt/lists/*


COPY --from=builder /usr/local/bin/terraform /usr/local/bin/terraform
COPY --from=builder /usr/local/bin/kubectl /usr/local/bin/kubectl
#COPY --from=builder /usr/bin/helm /usr/local/bin/helm
COPY --from=builder /usr/local/bin/helm /usr/local/bin/helm
COPY --from=builder /usr/local/bin/yq /usr/local/bin/yq

COPY validate.sh /usr/local/bin/validate.sh
RUN chmod +x /usr/local/bin/validate.sh

ENV LANG=C.UTF-8 \
    TERM=xterm-256color \
    PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

WORKDIR /root

CMD ["/bin/bash"]
