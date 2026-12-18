# listmonk

[![listmonk logo](https://user-images.githubusercontent.com/547147/231084896-835dba66-2dfe-497c-ba0f-787564c0819e.png)](https://listmonk.app)

listmonk is a standalone, self-hosted, newsletter and mailing list manager. It is fast, feature-rich, and packed into a single binary. It uses a PostgreSQL database as its data store.

Visit [listmonk.app](https://listmonk.app) for more info. Check out the [**live demo**](https://demo.listmonk.app).

This repository holds a local setup for listmonk: a Docker Compose stack, setup scripts, a terminal recording (cast file), a PocketFlow analysis PDF, and a small set of extracted Go source files for study.

## What is in this repo

- `docker-compose.yml` - the official listmonk stack (app + Postgres).
- `casts/listmonk.cast` - an asciinema recording of the local setup.
- `listmonk-setup/` - shell scripts that repeat the recording. See `listmonk-setup/README.md`.
- `pocketflow/listmonk-Pocketflow.pdf` - a PocketFlow codebase analysis of listmonk.
- `source file/` - seven Go files taken from listmonk's core package, for study.
- `uploads/` - the folder mounted into the container for media files.

## Installation

### Docker

The latest image is available on DockerHub at [`listmonk/listmonk:latest`](https://hub.docker.com/r/listmonk/listmonk/tags?page=1&ordering=last_updated&name=latest).
Download and use the sample [docker-compose.yml](https://github.com/knadh/listmonk/blob/master/docker-compose.yml).

```shell
# Download the compose file to the current directory.
curl -LO https://github.com/knadh/listmonk/raw/master/docker-compose.yml

# Run the services in the background.
docker compose up -d
```

Visit `http://localhost:9000`

See [installation docs](https://listmonk.app/docs/installation)

__________________

### Binary

- Download the [latest release](https://github.com/knadh/listmonk/releases) and extract the listmonk binary.
- `./listmonk --new-config` to generate config.toml. Edit it.
- `./listmonk --install` to setup the Postgres DB (or `--upgrade` to upgrade an existing DB. Upgrades are idempotent and running them multiple times have no side effects).
- Run `./listmonk` and visit `http://localhost:9000`

See [installation docs](https://listmonk.app/docs/installation)
__________________

### Local setup (this repo)

1. Clone the repo and enter it:

   ```
   git clone https://github.com/balambikap/listmonk.git
   cd listmonk
   ```

2. Install the tools (first time only, needs sudo on Debian/Ubuntu):

   ```
   cd listmonk-setup
   chmod +x *.sh
   ./01-prereqs.sh
   ```

3. Fetch the compose file and start the stack:

   ```
   ./02-fetch-compose.sh
   LISTMONK_ADMIN_USER=admin LISTMONK_ADMIN_PASSWORD='YourStrongPassword' ./03-start-stack.sh
   ```

   Or run `./setup.sh` to do the fetch and start in one step.

4. Check the stack and write a proof file:

   ```
   ./05-health-check.sh
   ```

5. Open http://localhost:9000 in the browser and log in as the admin user.

## Stop and clean up

- Stop the stack, keep the data: `./90-stop-stack.sh`
- Stop and delete the data: `./90-stop-stack.sh --wipe`
- Follow the logs: `./91-logs.sh`

## Settings

Edit `listmonk-setup/config.env`, or pass values in the shell:

```
LISTMONK_HOME=/opt/listmonk ./listmonk-setup/02-fetch-compose.sh
```

Defaults:

- Install folder: `$HOME/listmonk-lab`
- Site address: `http://localhost`
- App port: 9000

## Cast file

`casts/listmonk.cast` is an asciinema v2 recording. Play it with:

```
asciinema play casts/listmonk.cast
```

Extract the typed commands with:

```
python3 listmonk-setup/extract_cast_commands.py casts/listmonk.cast
```

The output is a guide, not a script. The runnable form is in `listmonk-setup/`.

## Source files

The `source file/` folder holds seven Go files taken from listmonk's core package, for study. It is not the full source tree. Clone https://github.com/knadh/listmonk for the complete code.

## Troubleshooting

- Port 9000 is busy: set `APP_PORT` in `listmonk-setup/config.env`, then start again.
- The app does not answer: run `./91-logs.sh` and read the last lines.
- Check the compose file without starting: `./03-start-stack.sh --check`
- Disk space: the images need about 200 MB. Run `df -h` first.

## Developers

listmonk is free and open source software licensed under AGPLv3. If you are interested in contributing, refer to the [developer setup](https://listmonk.app/docs/developer-setup). The backend is written in Go and the frontend is Vue with Buefy for UI.

## License

listmonk is licensed under the AGPL v3 license. See https://github.com/knadh/listmonk.
