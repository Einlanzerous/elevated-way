# Elevated Way

A Strapi v5 headless CMS for an urbanist activism platform focused on Chicago transit and urban policy. Named after the "L" — Chicago's elevated rail lines.

## Content Types

| Collection | Description |
|---|---|
| Category | Taxonomy for blog posts, scraped articles, and RSS sources |
| Tag | Freeform labels for blog posts |
| Blog Post | Articles with rich text, media, and video |
| Legislative Bill | Bills tracked across IL House, IL Senate, and Chicago City Council |
| Organization | Advocacy orgs, government bodies, media outlets, etc. |
| Contact | People (elected officials, staff, organizers, allies) |
| Campaign | Activism campaigns linking bills, contacts, and content |
| Email Template | Reusable email templates with merge placeholders |
| Interaction Log | Tracks outreach: emails, calls, meetings, testimony |
| RSS Source | RSS feeds for automated article ingestion |
| Scraped Article | Articles fetched from RSS or web scraping |

## Local Development

### Prerequisites

- Node.js >= 20
- PostgreSQL
- npm

### Setup

```bash
# Install dependencies
npm install

# Copy environment file and edit values
cp .env.example .env

# Start in development mode (with hot reload)
npm run develop
```

The admin panel will be available at `http://localhost:1337/admin`. On first run you'll be prompted to create an admin user.

### Available Scripts

| Command | Description |
|---|---|
| `npm run develop` | Start with hot reload (watch mode) |
| `npm run start` | Start in production mode |
| `npm run build` | Build the admin panel |

## Docker

### Build locally

```bash
docker build -t elevated-way .
```

### Run locally

```bash
docker run -p 1337:1337 \
  -e DATABASE_CLIENT=postgres \
  -e DATABASE_HOST=host.docker.internal \
  -e DATABASE_PORT=5432 \
  -e DATABASE_NAME=elevated_way \
  -e DATABASE_USERNAME=strapi \
  -e DATABASE_PASSWORD=strapi \
  -e APP_KEYS=key1,key2,key3,key4 \
  -e API_TOKEN_SALT=randomsalt \
  -e ADMIN_JWT_SECRET=randomsecret \
  -e TRANSFER_TOKEN_SALT=randomsalt \
  -e JWT_SECRET=randomsecret \
  elevated-way
```

## Deployment

The Docker image is automatically built and pushed to `ghcr.io/einlanzerous/elevated-way:latest` on every push to `main` via GitHub Actions.

The image is consumed by a separate infrastructure repo using docker-compose with PostgreSQL.

### Required Environment Variables

| Variable | Description |
|---|---|
| `DATABASE_CLIENT` | Database client (`postgres`) |
| `DATABASE_HOST` | Database hostname |
| `DATABASE_PORT` | Database port |
| `DATABASE_NAME` | Database name |
| `DATABASE_USERNAME` | Database user |
| `DATABASE_PASSWORD` | Database password |
| `DATABASE_SSL` | Enable SSL (`true`/`false`) |
| `APP_KEYS` | Comma-separated session keys |
| `API_TOKEN_SALT` | Salt for API tokens |
| `ADMIN_JWT_SECRET` | Secret for admin JWT |
| `TRANSFER_TOKEN_SALT` | Salt for transfer tokens |
| `JWT_SECRET` | Secret for user JWTs |
| `NODE_ENV` | `production` for deployed instances |

## Project Structure

```
src/
├── api/
│   ├── blog-post/
│   ├── campaign/
│   ├── category/
│   ├── contact/
│   ├── email-template/
│   ├── interaction-log/
│   ├── legislative-bill/
│   ├── organization/
│   ├── rss-source/
│   ├── scraped-article/
│   └── tag/
├── admin/
├── extensions/
└── index.ts
config/
├── admin.ts
├── api.ts
├── database.ts
├── middlewares.ts
├── plugins.ts
└── server.ts
```

Each content type under `src/api/<name>/` contains:
- `content-types/<name>/schema.json` — the schema definition
- `controllers/<name>.ts` — core controller
- `services/<name>.ts` — core service
- `routes/<name>.ts` — core router
