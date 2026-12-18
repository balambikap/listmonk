# listmonk local setup: how it fits together

## 1. The browser talks to one port only

```
  Your browser                      Docker host (this computer)
  ─────────────                     ───────────────────────────
  http://localhost:9000 ── port 9000 ──▶  listmonk_app
                                          (web app + API)
```

## 2. The two containers

```
  ┌────────────────────┐      ┌────────────────────┐
  │ listmonk_app       │      │ listmonk_db        │
  │ listmonk image     │─────▶│ postgres:17-alpine  │
  │ port 9000          │      │ port 5432          │
  └────────────────────┘      └────────────────────┘
```

Start order: db first (must report healthy), then app.

## 3. What is on your disk

```
/home/balambika/
│
├── listmonk/                       the repo (this folder)
│   ├── docker-compose.yml          defines the two containers
│   ├── uploads/                    mounted media files
│   └── listmonk-setup/             the scripts I made
│
└── listmonk-lab/                   created by the scripts
    ├── docker-compose.yml          downloaded copy
    └── evidence/
        └── bringup_evidence.txt    the output of the health check
```

## 4. Start and stop

```
  start   ./03-start-stack.sh      starts the containers
  stop    ./90-stop-stack.sh       stops them, data is kept
  wipe    ./90-stop-stack.sh --wipe stops them and deletes the data
  logs    ./91-logs.sh             follows the log of every container
```
