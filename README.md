# listmonk

listmonk is a self-hosted newsletter and mailing list manager.
See https://listmonk.app for the project.

This repository holds a local setup for listmonk: a Docker Compose stack,
setup scripts, a terminal recording (cast file), a PocketFlow analysis PDF,
and a small set of extracted Go source files for study.

## What is in this repo

- `docker-compose.yml` - the official listmonk stack (app + Postgres).
- `casts/listmonk.cast` - an asciinema recording of the local setup.
- `listmonk-setup/` - shell scripts that repeat the recording. See `listmonk-setup/README.md`.
- `pocketflow/listmonk-Pocketflow.pdf` - a PocketFlow codebase analysis of listmonk.
- `source file/` - seven Go files taken from listmonk's core package, for study.
- `uploads/` - the folder mounted into the container for media files.

## Requirements

- A Linux, macOS, or Windows machine with Docker and Docker Compose v2.
- The prereq script installs tools on Debian or Ubuntu (apt-get). On other systems, install git, curl, docker and the compose plugin by hand.
- Free ports: 9000 (app) and 5432 (database, localhost only).

## Quick start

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

The `source file/` folder holds seven Go files taken from listmonk's core package,
for study. It is not the full source tree. Clone https://github.com/knadh/listmonk
for the complete code.

## Troubleshooting

- Port 9000 is busy: set `APP_PORT` in `listmonk-setup/config.env`, then start again.
- The app does not answer: run `./91-logs.sh` and read the last lines.
- Check the compose file without starting: `./03-start-stack.sh --check`
- Disk space: the images need about 200 MB. Run `df -h` first.

## License

listmonk is released under the MIT license. See https://github.com/knadh/listmonk.