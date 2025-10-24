FROM debian:bookworm-slim

# Evitar prompts interativos
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update --fix-missing && \
    apt-get install -y \
    curl \
    sudo \
    adduser

RUN apt-get upgrade -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

ARG DOCKER_GID=999
RUN groupadd -g ${DOCKER_GID} docker

RUN adduser --disabled-password --gecos "" runner && \
    usermod -aG sudo,docker runner && \
    echo "runner ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER runner
WORKDIR /home/runner

# Download the latest runner package
ARG RUNNER_VERSION=2.329.0
RUN curl -o actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz -L https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz && \
    tar xzf ./actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz && \
    rm actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz

RUN sudo ./bin/installdependencies.sh

COPY --chown=runner:runner register.sh ./
RUN chmod +x register.sh

CMD ["tail", "-f", "/dev/null"]
