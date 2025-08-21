ARG BASE_IMAGE=ubuntu:24.04
FROM ${BASE_IMAGE}

ARG SJP_VERSION
ARG SJP_CHECKSUM

WORKDIR /opt/StaticJinjaPlus

RUN apt-get update \
    && apt-get install -y curl tar python3 python3-pip python3-venv git \
    && rm -rf /var/lib/apt/lists/*

ADD --checksum=${SJP_CHECKSUM} \
    https://github.com/MrDave/StaticJinjaPlus/archive/refs/tags/${SJP_VERSION}.tar.gz \
    /tmp/StaticJinjaPlus.tar.gz

RUN tar -xzf /tmp/StaticJinjaPlus.tar.gz --strip-components=1 \
    && rm /tmp/StaticJinjaPlus.tar.gz

COPY requirements.txt .

RUN python3 -m venv venv \
    && ./venv/bin/pip install --upgrade pip \
    && ./venv/bin/pip install -r requirements.txt

CMD ["bash"]
