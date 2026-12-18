# listmonk local setup scripts

These scripts repeat the local setup that is recorded in `../casts/listmonk.cast`.
They use Docker Compose and the official listmonk image.

## What the recording does

The cast shows this order of commands:

1. `mkdir -p ~/listmonk && cd ~/listmonk`
2. `curl -LO https://github.com/knadh/listmonk/raw/master/docker-compose.yml`
3. `docker compose up -d`
4. `LISTMONK_ADMIN_USER=admin LISTMONK_ADMIN_PASSWORD=your_strong_password docker compose up -d`
5. `docker compose logs -f app`

## Scripts

| Script | What it does |
| --- | --- |
| `config.env` | Settings: install folder, ports |
| `01-prereqs.sh` | Installs git, curl, docker and the compose plugin (needs sudo) |
| `02-fetch-compose.sh` | Downloads the official docker-compose.yml |
| `03-start-stack.sh` | Starts the stack, waits for health; `--check` only validates |
| `04-create-admin.sh` | Creates or recreates the admin user |
| `05-health-check.sh` | Checks the web page; writes a proof file |
| `90-stop-stack.sh` | Stops the stack (`--wipe` also deletes the data) |
| `91-logs.sh` | Follows the container logs |
| `setup.sh` | Runs 02 and 03, then prints the next steps |
| `extract_cast_commands.py` | Reads the cast file and prints the typed commands |

## Quick start

```bash
cd ~/Downloads/listmonk-setup
chmod +x *.sh
./setup.sh --prereqs     # first time only; needs sudo for docker
./04-create-admin.sh admin 'YourStrongPassword'
./05-health-check.sh     # check and write the proof file
```

Then open http://localhost:9000 in the browser and log in as that admin user.

## Settings

Change `config.env`, or pass the values in the shell:

```bash
LISTMONK_HOME=/opt/listmonk ./02-fetch-compose.sh
```

Defaults:
- Install folder: `$HOME/listmonk-lab`
- Site address: `http://localhost`
- App port: 9000
- Database port: 5432 (localhost only)
