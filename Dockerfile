FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:2e394d17615d6ab96cd95959accfb917783199a53e09af1f6da7fb26a1f823ee AS extension-base

FROM mediawiki:1.47@sha256:2e394d17615d6ab96cd95959accfb917783199a53e09af1f6da7fb26a1f823ee
RUN a2enmod remoteip rewrite

COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins
COPY --from=extension-base vendor /var/www/html/vendor

RUN chown -R www-data:65534 . && chmod -R 0550 .
