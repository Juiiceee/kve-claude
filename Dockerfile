# Apogee with Claude Code inside, for the `claude_cli` AI provider.
# The Apogee binary comes untouched from the official image; this image only adds Claude Code.
# It contains no Claude credentials: you sign in once inside the container, and the session
# lives in the /claude volume.

ARG APOGEE_IMAGE=ghcr.io/juiiceee/apogee:latest
FROM ${APOGEE_IMAGE} AS apogee

FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl bash \
 && rm -rf /var/lib/apt/lists/*

# Same uid/gid as the first user of a Raspberry Pi or most Linux machines, so a data folder
# bind-mounted from the host keeps working without chown.
RUN groupadd -g 1000 app && useradd -u 1000 -g 1000 -m -d /home/app -s /bin/bash app

USER app
WORKDIR /home/app
# Official native installer: ~/.local/bin/claude. Fail the build if it does not run.
RUN curl -fsSL https://claude.ai/install.sh | bash \
 && /home/app/.local/bin/claude --version

USER root
COPY --from=apogee /apogee /usr/local/bin/apogee
RUN mkdir -p /data /claude && chown app:app /data /claude

USER app
ENV HOME=/home/app \
    PATH=/home/app/.local/bin:$PATH \
    APOGEE_DATA_DIR=/data \
    APOGEE_AI_PROVIDER=claude_cli \
    APOGEE_CLAUDE_BIN=/home/app/.local/bin/claude \
    CLAUDE_CONFIG_DIR=/claude \
    DISABLE_AUTOUPDATER=1

EXPOSE 8096
VOLUME ["/data", "/claude"]
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD ["apogee", "healthcheck"]
ENTRYPOINT ["apogee"]
