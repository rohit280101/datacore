# Development quick start

This repo includes helper scripts to build the frontend, install backend dependencies, start the backend, and stop it.

Quick commands

Build, install, and start (recommended):

```bash
cd /Users/rohitgupta/Documents/Data\ Mantri
./scripts/dev_start.sh
```

Start quickly if build and venv exist:

```bash
./scripts/dev_start.sh --no-frontend-install --no-backend-install
```

Stop the background dev server:

```bash
./scripts/dev_stop.sh
# or force
./scripts/dev_stop.sh --force
```

Notes
- The start script builds the frontend and copies the `frontend/dist` files into `backend/dist` so the Flask app can serve static files.
- For macOS and some Python versions, `psycopg2-binary` may fail to build; the start script filters it out for dev installs. If you need PostgreSQL locally, install system libs (e.g., `brew install postgresql`) and then install `psycopg2-binary` in the venv manually.
- Logs are written to `backend/dev_server.log`.

