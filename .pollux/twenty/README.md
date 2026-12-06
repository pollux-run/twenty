# Twenty on Pollux

Import this fork from the repository root in Pollux. The root `pollux.toml` points to `.pollux/twenty/Dockerfile`. Both Twenty's backend and frontend are built from the commit Pollux received. The background worker uses the same resulting image as the web service.

Pollux gives the web service and worker a PostgreSQL database, managed cache and S3-compatible file store in each environment. The database migration task initializes or upgrades the database and registers cron jobs. BullMQ uses the Redis-compatible cache with eviction disabled. Cache storage is host-local, so loss of the cache host can lose queued jobs.

## Validate the private PR twin

1. Enable the Pollux managed cache on the target cell.
2. Set `ENCRYPTION_KEY` and `APP_SECRET` as sealed variables for production and twins. Generate a separate value for each key and scope. Keep the production values stable across deployments. Use a random 32-byte value encoded in base64 for `ENCRYPTION_KEY`.
3. Let Pollux build the branch and deploy its private twin. Check `/healthz`, complete first-admin setup, create a contact, verify a background job completes, and upload and download an attachment using synthetic data.
4. Merge into the fork's default branch once the twin passes. The root project's production deployment starts automatically. Repeat the smoke checks while production is private.

Email and external integrations require separate configuration.
