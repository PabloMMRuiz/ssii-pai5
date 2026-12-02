FROM kalilinux/kali-rolling@sha256:84f3e2652478d27ec240743a5935be6948c409e099207f407517f7891ab56321

ARG DEBIAN_FRONTEND=noninteractive
ARG INSTALL_METASPLOIT=false
ARG KALI_MIRROR=http://mirror.raiolanetworks.com/kali

RUN sed -i "s|http://http.kali.org/kali/|${KALI_MIRROR}/|g" /etc/apt/sources.list.d/kali.sources \
    && apt-get -o Acquire::Retries=5 update \
    && apt-get -o Acquire::Retries=5 install --yes --no-install-recommends \
        ca-certificates \
        curl \
        dnsutils \
        exploitdb \
        ffuf \
        file \
        git \
        gobuster \
        hydra \
        iproute2 \
        iputils-ping \
        jq \
        john \
        less \
        nano \
        netcat-openbsd \
        nikto \
        nmap \
        openssh-client \
        procps \
        python3 \
        python3-pip \
        sqlmap \
        tcpdump \
        tmux \
        vim-tiny \
        wget \
        whatweb \
        distcc \
    && if [ "$INSTALL_METASPLOIT" = "true" ]; then \
        apt-get -o Acquire::Retries=5 install --yes --no-install-recommends metasploit-framework; \
    fi \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY docker/attacker/entrypoint.sh /usr/local/bin/lab-entrypoint

RUN chmod 0755 /usr/local/bin/lab-entrypoint \
    && mkdir -p /workspace /evidence /opt/lab

WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/lab-entrypoint"]
CMD ["sleep", "infinity"]

