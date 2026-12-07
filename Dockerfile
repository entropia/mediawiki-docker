FROM ghcr.io/entropia/mediawiki-extension-bundle-base:main@sha256:740503685ad7673883a48c07635fc2281154efbd8d417962958004553f611df2 AS extension-base

FROM mediawiki:1.43.13@sha256:37070403ae62f77add55017a7692d9e4e1d068128f002d2ac91e278b2ffd8bd2

RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
