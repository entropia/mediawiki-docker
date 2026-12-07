FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:f9bbbc0d7ae880b3a9513100cf8457675305de379fa7aaf325f3350f2fa5395d AS extension-base

FROM mediawiki:1.47@sha256:88b61b3a523c170d60fd8770c632da393bf00d959c9fc4fb52ebf53bd8aaa115
RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
