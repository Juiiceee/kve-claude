<p align="center">
  <img src="https://raw.githubusercontent.com/Juiiceee/apogee/main/web/icon.svg" width="88" alt="">
</p>

<h1 align="center">apogee-claude</h1>

<p align="center">
  <b><a href="https://github.com/Juiiceee/apogee">Apogee</a>, the self-hosted wine cellar, with Claude Code inside.</b><br>
  Scan labels and pair wines with your Claude subscription instead of an API key.
</p>

<p align="center">
  <a href="https://github.com/Juiiceee/apogee-claude/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/Juiiceee/apogee-claude/build.yml?branch=main&label=build&style=flat-square" alt="Build"></a>
  <a href="https://github.com/Juiiceee/apogee/releases/latest"><img src="https://img.shields.io/github/v/release/Juiiceee/apogee?label=apogee&style=flat-square&color=c9a45c" alt="Apogee version"></a>
  <a href="https://github.com/Juiiceee/apogee-claude/pkgs/container/apogee-claude"><img src="https://img.shields.io/badge/docker-ghcr.io%2Fjuiiceee%2Fapogee--claude-2496ED?style=flat-square&logo=docker&logoColor=white" alt="Docker image"></a>
  <img src="https://img.shields.io/badge/arch-amd64%20%7C%20arm64-555?style=flat-square" alt="amd64 and arm64">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Juiiceee/apogee-claude?style=flat-square&color=7a1f2b" alt="AGPL-3.0"></a>
</p>

<p align="center">
  <a href="https://github.com/Juiiceee/apogee/stargazers"><img src="https://img.shields.io/github/stars/Juiiceee/apogee?style=social&label=Star%20Apogee" alt="Star Apogee"></a>
</p>

![Apogee on a phone: home, cellar map and a wine page](https://raw.githubusercontent.com/Juiiceee/apogee/main/docs/screenshots/phone.png)

## Why this image

Apogee's AI features (label scan, food pairing) normally use an API key: Anthropic, DeepSeek, OpenAI, Ollama… If you already use [Claude Code](https://docs.claude.com/en/docs/claude-code) with a Claude subscription, this image lets Apogee use it instead, through its `claude_cli` provider.

- **The same Apogee.** The binary is copied untouched from the official `ghcr.io/juiiceee/apogee` image. Nothing is forked, so nothing drifts.
- **Always up to date.** A GitHub Action checks every night and rebuilds when Apogee has a new release, and every Monday anyway for a newer Claude Code.
- **No credentials in the image.** You sign in to Claude yourself, once, inside your container. The session stays in a volume on your machine.

Using an API key? You do not need this image: take the [official one](https://github.com/Juiiceee/apogee#quick-start), it is about 3 MB.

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

Type `/login`, open the link it prints, approve, paste the code back, then `/exit`. Open `http://<your-machine>:8096`: on first launch Apogee asks you to create the admin account, and the *Scan* button is there.

Every other setting (accounts, reverse proxy, backups, Homepage widget) works as in [Apogee's README](https://github.com/Juiiceee/apogee#readme).

### Moving from the official image

Keep your data folder or volume, change `image:` to `ghcr.io/juiiceee/apogee-claude:latest`, add the `./claude:/claude` volume, remove the `APOGEE_AI_*` variables, then sign in as above. This image runs as uid 1000 (the official one as 65532): run `sudo chown -R 1000:1000 data` on a host folder.

## Update

```sh
docker compose pull && docker compose up -d
```

In Portainer: the `apogee` container, **Recreate**, with **Pull latest image** on. Your cellar and the Claude session are kept.

## Image

| Tag | Contents |
|---|---|
| `latest` | latest Apogee release, latest Claude Code at build time |
| `0.1.2`, … | a given Apogee release |

- Platforms: `linux/amd64`, `linux/arm64` (Raspberry Pi 4 and 5).
- Size: about 550 MB on disk, most of it Claude Code itself (340 MB).
- Runs as uid 1000. Claude Code's own auto-update is off: updates come with the image.

## License

[AGPL-3.0](LICENSE), like Apogee.
