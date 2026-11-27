FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    make \
    curl \
    ca-certificates \
    pkg-config \
    libboost-all-dev \
    libcurl4-openssl-dev \
    libssl-dev \
    nlohmann-json3-dev \
    zlib1g-dev \
    libsqlite3-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN make JOBS=1

RUN useradd --system --create-home cppbot

USER cppbot

CMD ["./build/cppbot"]
