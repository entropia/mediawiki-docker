FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:db7b35988656ae56feb69ae4598525989498ad6c6953d7a20948094f2a43b39d AS extension-base

FROM mediawiki:1.47@sha256:225096fc716bd4f7be0b3095f3c1ba0a824555aa12612e9e7289358ae6d9f7ad
RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
