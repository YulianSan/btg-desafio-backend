FROM rust:1.90

ARG UID=1000
ARG GID=1000

RUN echo "create dev user with uid $UID"

RUN addgroup --gid $GID devs && \
    adduser --disabled-password --gecos "" --uid $UID --gid $GID dev

USER dev

RUN cargo install cargo-watch

WORKDIR /app
