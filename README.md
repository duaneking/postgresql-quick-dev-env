# Local PostgreSQL

A standalone Dev-Only PostgreSQL and pgAdmin environment for local
software development using Docker Compose by [https://duanefking.com/](https://duanefking.com/)

# You have been warned.

This is not to be used for production.

Production system should be locked down much more than this, for your security.

This is written to be useful as part of a developer machines configuration. Effort has been made to make sure that you don't hurt yourself, but as a developer I also expect you to be responsible for your use of your own tools and code.

I'm not responsible for your use of this or anything that follows.

## Requirements

This works fine on my Windows 11 Professional Development Machine.

It needs the following installed:
- Docker Desktop
    - Docker Compose
    - Linux container support

## Architecture

```mermaid
flowchart LR
    Your_Application -->|5432| PostgreSQL
    Your_Browser -->|8888| pgAdmin

    subgraph Docker
        pgAdmin -->|5432| PostgreSQL
        PostgreSQL --> DatabaseVolume[(postgres_data)]
        pgAdmin --> AdminVolume[(pgadmin_data)]
    end
```

## Configuration

Create a `.env` file containing the configuration documented
in `.env.example`.

The `.env.example` file is documentation only. It contains
no credentials and is never automatically copied or consumed because the last thing I want is somebody who doesn't have the experience to hurt themselves.

The `.env` file is excluded from source control for the same reasons.

Docker Compose reads the configuration directly without
modifying the host environment.

## Start

```cmd
start-postgresql.bat
```

Pulls the latest container images, starts PostgreSQL and
pgAdmin, and displays their connection endpoints.

The lack of using specific versions is intentional; See below.

## Stop

```cmd
stop-postgresql.bat
```

Stops and removes the containers while retaining persistent
data.

## PostgreSQL

- Host: localhost
- Port: 5432

Database names and credentials are configured in `.env`.

## pgAdmin

http://localhost:8888

Authenticate using the credentials configured in `.env`.

When registering PostgreSQL through pgAdmin, use `postgres`
as the hostname and `5432` as the port.

## Network

Both services bind to all host network interfaces because this is a local dev setup Configuration only.

Applications running in separate Docker containers can
connect through `host.docker.internal`.

## Storage

Docker manages persistent storage through named volumes.

## Updates

The startup script intentionally pulls the latest images on every run.

Running the latest versions during local development provides an early warning system for production updates, allowing developers to identify breaking changes, compatibility issues, and migration requirements before they affect production.

PostgreSQL major version upgrades may require data migration.

Developers are responsible for monitoring and validating version changes.

Looking for the most recent is just me helping you do your job.
