FROM ubuntu:24.04

ENV LICENSE=accept

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates procps \
 && rm -rf /var/lib/apt/lists/*

RUN --mount=type=bind,source=ace.tar.gz,target=/tmp/ace.tar.gz \
    mkdir -p /opt/ibm/ace-12 \
 && tar -xzf /tmp/ace.tar.gz --strip-components=1 -C /opt/ibm/ace-12 \
 && rm -rf /opt/ibm/ace-12/tools \
 && groupadd -f mqbrkrs \
 && /opt/ibm/ace-12/ace make registry global accept license silently \
 && useradd --uid 1001 --create-home --home-dir /home/aceuser --shell /bin/bash -G mqbrkrs aceuser \
 && chown -R aceuser:mqbrkrs /var/mqsi

USER aceuser

WORKDIR /home/aceuser

RUN bash -c ". /opt/ibm/ace-12/server/bin/mqsiprofile && mqsicreateworkdir /home/aceuser/ace-server"
