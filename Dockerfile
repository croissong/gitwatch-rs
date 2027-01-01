FROM rust:1.101 as builder
WORKDIR /src

RUN apt-get update && apt-get install -y \
    libssl-dev \
    libgit2-dev \
    && rm -rf /var/lib/apt/lists/*

COPY . .
RUN cargo install --path .



FROM rust:1.101-slim

COPY --from=builder /usr/local/cargo/bin/gitwatch /usr/local/bin/gitwatch

ENTRYPOINT [ "gitwatch" ]
