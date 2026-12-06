# Twenty on Pollux

This folder deploys Twenty v2.68.1 as a private Pollux project. In Pollux, set the project root to `.pollux/twenty`. The Dockerfile wraps a pinned upstream image. Changes to Twenty's application source require a new image pin or a source build to reach the running app.

The web service and background worker share the environment's PostgreSQL database, managed cache and S3-compatible file store. Pollux runs database initialization, upgrades and cron registration as a migration task. The Redis-compatible cache disables eviction for BullMQ. Its storage is host-local. Replacing the cache host can lose queued jobs.

## Before merging

1. Confirm the cell provides Pollux managed cache.
2. Set `ENCRYPTION_KEY` and `APP_SECRET` as sealed variables for production and twins. Generate a separate value for each key and scope. Keep the production values stable across deployments. Use a random 32-byte value encoded in base64 for `ENCRYPTION_KEY`. Never commit either value.
3. Deploy a private PR twin with synthetic data. Check `/healthz`, complete first-admin setup, create a contact, verify a background job completes, and upload and download an attachment.
4. Merge into the fork's default branch once the twin passes. Pollux starts the production deployment automatically. Repeat the smoke checks while production is private.

Email and external integrations are optional and require separate configuration.
