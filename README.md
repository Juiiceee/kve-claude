# apogee-claude

The [Apogee](https://github.com/Juiiceee/apogee) image with [Claude Code](https://docs.claude.com/en/docs/claude-code) inside, so the `claude_cli` AI provider (label scan, food pairing) works in Docker.

- **Same Apogee**: the binary is copied untouched from `ghcr.io/juiiceee/apogee`. Nothing is forked, so there is nothing to merge.
- **Kept up to date**: a GitHub Action checks every day and rebuilds when Apogee has a new release, and every Monday anyway for a newer Claude Code.
- **No credentials in the image**: you sign in to Claude yourself, once, inside the container. The session lives in the `/claude` volume on your machine.

If you use an API key (Anthropic, DeepSeek, OpenAI, Ollama…), you do not need this image: use the official one.

## Install

```sh
mkdir apogee && cd apogee
curl -fsSLO https://raw.githubusercontent.com/Juiiceee/apogee-claude/main/docker-compose.yml
mkdir -p data claude   # owned by uid 1000, the first user on a Pi
docker compose up -d
```

Then sign in to Claude, once:

```sh
docker exec -it apogee claude
```

Type `/login`, open the link it prints, approve, paste the code back, then `/exit`. Apogee can now read labels.

## Update

```sh
docker compose pull && docker compose up -d
```

Or "Pull and redeploy" in Portainer. The Claude session and your cellar are kept.

## Image

| Tag | |
|---|---|
| `latest` | latest Apogee release, latest Claude Code at build time |
| `0.1.2`… | a given Apogee release |

Platforms: `linux/amd64`, `linux/arm64`. Size: about 550 MB on disk, most of it Claude Code itself (340 MB); the official Apogee image is about 5 MB.

The container runs as uid 1000. Claude Code's own auto-update is off: updates come with the image.

## License

AGPL-3.0, like Apogee.
