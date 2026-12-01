# OpenCode Docker Image

**English** — A Docker image bundling OpenCode CLI with a full development toolkit: JDK 25, Python 3, Docker CLI, Node.js 22, yq, and more.

## Build

```bash
docker build -t opencode .
```

## Run

```bash
docker run --rm -it opencode
```

## Image Tags (GitHub Container Registry)

| Tag | Description |
|-----|-------------|
| `latest` | Latest build from `main` branch |
| `<version>` | Matches the installed `@opencode/cli` version (e.g. `2.x.x`) |

Pull:
```bash
docker pull ghcr.io/savchenkovv/opencode:latest
```

## What's Inside

- **JDK 25** (Eclipse Temurin)
- **Python 3** + pip + venv
- **Docker CLI** + Buildx + Compose
- **Node.js 22** LTS
- **OpenCode CLI** (`@opencode/cli`)
- **yq** — YAML processor
- **Git, jq, ripgrep, fd-find, tree**, and more

---

**Русский** — Docker-образ, содержащий OpenCode CLI и полный набор инструментов разработки: JDK 25, Python 3, Docker CLI, Node.js 22, yq и другие утилиты.

## Сборка

```bash
docker build -t opencode .
```

## Запуск

```bash
docker run --rm -it opencode
```

## Теги образа (GitHub Container Registry)

| Тег | Описание |
|-----|----------|
| `latest` | Последняя сборка из ветки `main` |
| `<version>` | Совпадает с версией установленного `@opencode/cli` (например, `2.x.x`) |

Скачать:
```bash
docker pull ghcr.io/savchenkovv/opencode:latest
```

## Что внутри

- **JDK 25** (Eclipse Temurin)
- **Python 3** + pip + venv
- **Docker CLI** + Buildx + Compose
- **Node.js 22** LTS
- **OpenCode CLI** (`@opencode/cli`)
- **yq** — процессор YAML
- **Git, jq, ripgrep, fd-find, tree** и другие утилиты
