FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        clang \
        curl \
        libtinfo5 \
        tar \
    && rm -rf /var/lib/apt/lists/*

RUN curl -L "https://github.com/emojicode/emojicode/releases/download/v1.0-beta.2/Emojicode-1.0-beta.2-Linux-x86_64.tar.gz" -o /tmp/emojicode.tar.gz \
    && tar -xzf /tmp/emojicode.tar.gz -C /tmp \
    && cp /tmp/Emojicode-1.0-beta.2-Linux-x86_64/emojicodec /usr/local/bin/emojicodec \
    && mkdir -p /usr/local/EmojicodePackages /usr/local/include/emojicode \
    && cp -r /tmp/Emojicode-1.0-beta.2-Linux-x86_64/packages/. /usr/local/EmojicodePackages/ \
    && cp -r /tmp/Emojicode-1.0-beta.2-Linux-x86_64/include/. /usr/local/include/emojicode/ \
    && chmod 755 /usr/local/bin/emojicodec \
    && rm -rf /tmp/emojicode.tar.gz /tmp/Emojicode-1.0-beta.2-Linux-x86_64

WORKDIR /app

COPY src/hello.emojic .

RUN emojicodec hello.emojic -o hello

CMD ["./hello"]
