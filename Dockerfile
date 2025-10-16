FROM google/cloud-sdk:latest

RUN apt-get update --fix-missing
RUN apt-get install -y curl sudo
RUN apt-get upgrade -y

# Limpeza
RUN apt-get autoclean && \
    apt-get -yq remove --purge && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

RUN adduser --disabled-password --gecos "" runner \
    && echo "runner ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER runner
WORKDIR /home/runner

# Download the latest runner package
RUN curl -o actions-runner-linux-x64-2.328.0.tar.gz -L https://github.com/actions/runner/releases/download/v2.328.0/actions-runner-linux-x64-2.328.0.tar.gz \
    && echo "01066fad3a2893e63e6ca880ae3a1fad5bf9329d60e77ee15f2b97c148c3cd4e  actions-runner-linux-x64-2.328.0.tar.gz" | shasum -a 256 -c \
    && tar xzf ./actions-runner-linux-x64-2.328.0.tar.gz

COPY --chown=runner:runner register.sh ./
RUN chmod +x register.sh

CMD ["./register.sh"]
# CMD ["tail", "-f", "/dev/null"]
