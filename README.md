# MemPalace Umbrel Packaging (Work in Progress)

This folder hosts everything needed to publish MemPalace as an Umbrel app. Umbrel apps are shipped as Git repositories that expose an app manifest plus the stack definition (Docker Compose). Plan:

1. **`Dockerfile`** – builds the container that exposes `mempalace.mcp_server` over TCP via `socat` (each connection spawns a fresh stdio-bound server, matching the MCP design).
2. **`docker-compose.yml`** – wraps the container with the required volumes/ports for Umbrel. Uses Compose v2 syntax without a `version` key (Umbrel requirement).
3. **`umbrel-app.yml`** – metadata (id, name, version, repo, icon URLs, etc.).
4. **`README.md`** – this file, plus end-user instructions.

## Development Workflow

1. Clone this repo somewhere separate (Umbrel expects every app to live in its own repo). For now we stage files here; once ready we will push `umbrel/` into a standalone repo, e.g. `github.com/<you>/mempalace-umbrel`.
2. Create a `develop` branch in that repo for ongoing changes. Umbrel’s official store generally pulls from `main`, so we can keep `develop` for testing before tagging releases.
3. To test locally, add the repo as a “community app store” in Umbrel’s settings (Settings → Community Apps → Add), pointing to the Git URL. The app will show up in the Umbrel UI for install.
4. Use Portainer or `umbrel-dev` to tail logs, verify volumes, etc. When satisfied, raise a PR against `getumbrel/umbrel-apps` or share the community repo.

## TODO

- Flesh out `Dockerfile` (install `mempalace`, create user, configure entrypoint).
- Define Compose service (volumes for palace data + optional chat dumps, expose MCP port, healthcheck).
- Author a first `umbrel-app.yml` manifest (icon, version, categories, default env).
- Document how Codex hooks/MCP clients reach the Umbrel-hosted service (SSH tunnel vs LAN port).

Once these items are ready we can split off the `umbrel` folder into its own repo and point Umbrel/Portainer at it.

## TCP/STDIO Bridge

`mempalace.mcp_server` speaks JSON-RPC over stdio. Inside the container we wrap it with `socat`, which listens on `MEMPALACE_PORT` (default 5005) and spawns a fresh server per TCP connection while wiring the socket to stdin/stdout. Clients can connect directly via `nc <umbrel-ip> 5005` or tunnel the port back to localhost before registering the MCP endpoint.
