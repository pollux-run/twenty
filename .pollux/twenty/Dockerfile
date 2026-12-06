FROM twentycrm/twenty:v2.68.1@sha256:d8ea29a7e755b0e12d8b03307a602aab340f4f951acefde22b16f897cd5158a4

COPY --chmod=0555 entrypoint.sh /usr/local/bin/pollux-twenty
COPY --chmod=0555 migrate.sh /usr/local/bin/pollux-twenty-migrate

ENTRYPOINT ["/usr/local/bin/pollux-twenty"]
CMD ["node", "dist/main"]
