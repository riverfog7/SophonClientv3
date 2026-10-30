FROM swift:6.4.1-noble

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        btop \
        ca-certificates \
        curl \
        grep \
        groff \
        less \
        ripgrep \
        tree \
    && install -d -m 0755 /etc/apt/keyrings \
    && curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        -o /etc/apt/keyrings/github-cli.gpg \
    && chmod a+r /etc/apt/keyrings/github-cli.gpg \
    && printf 'deb [arch=%s signed-by=/etc/apt/keyrings/github-cli.gpg] https://cli.github.com/packages stable main\n' \
        "$(dpkg --print-architecture)" > /etc/apt/sources.list.d/github-cli.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends gh \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://awscli.amazonaws.com/v2/install.sh -o /tmp/install-aws-cli.sh \
    && bash /tmp/install-aws-cli.sh --system --quiet \
    && rm /tmp/install-aws-cli.sh

COPY --chown=ubuntu:ubuntu bash_aliases /home/ubuntu/.bash_aliases
