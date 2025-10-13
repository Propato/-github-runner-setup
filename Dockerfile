FROM google/cloud-sdk:latest

RUN apt-get update --fix-missing
RUN apt-get install -y curl sudo
# RUN apt-get install -y curl wget libicu-dev sudo perl adduser docker-cli
RUN apt-get upgrade -y

# RUN mkdir -p /usr/local/lib/docker/cli-plugins && \
#     curl -SL https://github.com/docker/compose/releases/download/v2.39.4/docker-compose-linux-x86_64 -o /usr/local/lib/docker/cli-plugins/docker-compose && \
#     chmod +x /usr/local/lib/docker/cli-plugins/docker-compose

# Limpeza
RUN apt-get autoclean && \
    apt-get -yq remove --purge && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# ARG DOCKER_GID=999
# RUN groupmod -g ${DOCKER_GID} docker

RUN adduser --disabled-password --gecos "" runner \
    && echo "runner ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
# && usermod -aG sudo,docker runner \

USER runner
WORKDIR /home/runner

ARG NODE_VERSION=22.20.0
ENV NVM_DIR=/home/runner/.nvm

RUN mkdir -p $NVM_DIR && \
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
RUN . "$NVM_DIR/nvm.sh" && nvm install ${NODE_VERSION} && \
    nvm use v${NODE_VERSION} && \
    nvm alias default v${NODE_VERSION} && \
    PATH="${NVM_DIR}/versions/node/v${NODE_VERSION}/bin/:${PATH}"

# Download the latest runner package
RUN curl -o actions-runner-linux-x64-2.328.0.tar.gz -L https://github.com/actions/runner/releases/download/v2.328.0/actions-runner-linux-x64-2.328.0.tar.gz \
    && echo "01066fad3a2893e63e6ca880ae3a1fad5bf9329d60e77ee15f2b97c148c3cd4e  actions-runner-linux-x64-2.328.0.tar.gz" | shasum -a 256 -c \
    && tar xzf ./actions-runner-linux-x64-2.328.0.tar.gz

COPY --chown=runner:runner register.sh ./
RUN chmod +x register.sh

CMD ["./register.sh"]
# CMD ["tail", "-f", "/dev/null"]