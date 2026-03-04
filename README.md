# Docker Compose for OpenEMR & Kimai

This repository provides a Docker Compose configuration to run OpenEMR and Kimai with a MySQL database.

## Quick Start

```bash
docker compose up
```

## Prerequisites

- Docker

## Services

- **OpenEMR**: Medical practice management system
- **Kimai**: Time tracking application
- **MySQL**: Database backend

## Configuration

Edit the `.env` file to customize database credentials and application settings.

## Stopping Services

```bash
docker compose down
```

## Troubleshooting

For issues, check the logs:

```bash
docker compose logs -f
```