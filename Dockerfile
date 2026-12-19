FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:f9909eee63de5c4f40453b400b371e0848bee797e66385187e94948dd7db92bb AS extension-base

FROM mediawiki:1.47@sha256:e2e3e9db737b3a24720bd381ebcca2952b211a1637f32a546e426ff4af40efae
RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
