FROM ghcr.io/entropia/mediawiki-extension-bundle-base:main@sha256:a27d95607bf854d9d67179b0c261c899a719c95afafb7c65df926f418df5d789 AS extension-base

FROM mediawiki:1.43.13@sha256:37070403ae62f77add55017a7692d9e4e1d068128f002d2ac91e278b2ffd8bd2

RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
