FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:d174815b15727fa794dfbd3c4f8c832ab8396dfc1996da6310d0c1fc98c0a757 AS extension-base

FROM mediawiki:1.47@sha256:225096fc716bd4f7be0b3095f3c1ba0a824555aa12612e9e7289358ae6d9f7ad
RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
