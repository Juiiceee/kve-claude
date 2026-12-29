<p align="center">
  <img src="https://raw.githubusercontent.com/Juiiceee/kve/main/web/icon.svg" width="88" alt="">
</p>

<h1 align="center">kve-claude</h1>

<p align="center">
  <b><a href="https://github.com/Juiiceee/kve">Kve</a>, the self-hosted wine cellar, with Claude Code inside.</b><br>
  Scan labels and pair wines with your Claude subscription instead of an API key.
</p>

<p align="center">
  <a href="https://github.com/Juiiceee/kve-claude/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/Juiiceee/kve-claude/build.yml?branch=main&label=build&style=flat-square" alt="Build"></a>
  <a href="https://github.com/Juiiceee/kve/releases/latest"><img src="https://img.shields.io/github/v/release/Juiiceee/kve?label=kve&style=flat-square&color=c9a45c" alt="Kve version"></a>
  <a href="https://github.com/Juiiceee/kve-claude/pkgs/container/kve-claude"><img src="https://img.shields.io/badge/docker-ghcr.io%2Fjuiiceee%2Fkve--claude-2496ED?style=flat-square&logo=docker&logoColor=white" alt="Docker image"></a>
  <img src="https://img.shields.io/badge/arch-amd64%20%7C%20arm64-555?style=flat-square" alt="amd64 and arm64">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Juiiceee/kve-claude?style=flat-square&color=7a1f2b" alt="AGPL-3.0"></a>
</p>

<p align="center">
  <a href="https://github.com/Juiiceee/kve/stargazers"><img src="https://img.shields.io/github/stars/Juiiceee/kve?style=social&label=Star%20Kve" alt="Star Kve"></a>
</p>

![Kve on a phone: home, cellar map and a wine page](https://raw.githubusercontent.com/Juiiceee/kve/main/docs/screenshots/phone.png)

## Why this image

Kve's AI features (label scan, food pairing) normally use an API key: Anthropic, DeepSeek, OpenAI, Ollama… If you already use [Claude Code](https://docs.claude.com/en/docs/claude-code) with a Claude subscription, this image lets Kve use it instead, through its `claude_cli` provider.

- **The same Kve.** The binary is copied untouched from the official `ghcr.io/juiiceee/kve` image. Nothing is forked, so nothing drifts.
- **Always up to date.** A GitHub Action checks every night and rebuilds when Kve has a new release, and every Monday anyway for a newer Claude Code.
- **No credentials in the image.** You sign in to Claude yourself, once, inside your container. The session stays in a volume on your machine.

Using an API key? You do not need this image: take the [official one](https://github.com/Juiiceee/kve#quick-start), it is about 3 MB.

## Install

```sh
mkdir kve && cd kve
curl -fsSLO https://raw.githubusercontent.com/Juiiceee/kve-claude/main/docker-compose.yml
mkdir -p data claude   # owned by uid 1000, the first user on a Pi
docker compose up -d
```

Then sign in to Claude, once:

```sh
docker exec -it kve claude
```

Type `/login`, open the link it prints, approve, paste the code back, then `/exit`. Open `http://<your-machine>:8096`: on first launch Kve asks you to create the admin account, and the *Scan* button is there.

Every other setting (accounts, reverse proxy, backups, Homepage widget) works as in [Kve's README](https://github.com/Juiiceee/kve#readme).

### Moving from the official image

Keep your data folder or volume, change `image:` to `ghcr.io/juiiceee/kve-claude:latest`, add the `./claude:/claude` volume, remove the `KVE_AI_*` (or `APOGEE_AI_*`) variables, then sign in as above. This image runs as uid 1000 (the official one as 65532): run `sudo chown -R 1000:1000 data` on a host folder.

### Coming from apogee-claude

Kve was called Apogee until version 0.4. Nothing breaks if you do nothing: `ghcr.io/juiiceee/apogee-claude` still gets every new version and the `APOGEE_*` variables still work. To switch, keep your `docker-compose.yml` and change only the `image:` line to `ghcr.io/juiiceee/kve-claude:latest`.

If your container is still called `apogee`, sign in with `docker exec -it apogee claude`.

## Update

```sh
docker compose pull && docker compose up -d
```

In Portainer: the `kve` container, **Recreate**, with **Pull latest image** on. Your cellar and the Claude session are kept.

## Image

| Tag | Contents |
|---|---|
| `latest` | latest Kve release, latest Claude Code at build time |
| `0.5.0`, … | a given Kve release |

- Platforms: `linux/amd64`, `linux/arm64` (Raspberry Pi 4 and 5).
- Size: about 550 MB on disk, most of it Claude Code itself (340 MB).
- Runs as uid 1000. Claude Code's own auto-update is off: updates come with the image.

## License

[AGPL-3.0](LICENSE), like Kve.
