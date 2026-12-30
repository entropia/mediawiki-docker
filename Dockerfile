FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:bad964107d8242bc04d2d00afa37b0141252e0bb8d8eba9f27695badcf1def0e AS extension-base
FROM composer:2.11.4@sha256:e9b7acaf51666397cca0df2e570b7e1bf01a3bb8154737244025b6e215baaa0e AS composer
FROM mediawiki:1.47@sha256:6d864b91c32430983e5fd0f3167f35615f437fb7ccef8a525bc22ef566256de0 AS mediawiki-base

COPY --from=composer /usr/bin/composer /usr/bin/composer
COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins

WORKDIR /var/www/html

RUN apt-get update && apt-get install -y --no-install-recommends zip unzip libzip-dev && docker-php-ext-install zip
RUN for d in extensions/*/ skins/*/; do [ -f "$d/composer.json" ] && (cd "$d" && pwd && composer install --no-dev); done || true

RUN composer install --no-dev

FROM mediawiki:1.47@sha256:6d864b91c32430983e5fd0f3167f35615f437fb7ccef8a525bc22ef566256de0
RUN a2enmod remoteip rewrite

COPY --from=mediawiki-base /var/www/html/extensions /var/www/html/extensions
COPY --from=mediawiki-base /var/www/html/skins /var/www/html/skins
COPY --from=mediawiki-base /var/www/html/vendor /var/www/html/vendor

RUN sed -i 's@"guzzlehttp/guzzle": "7.17.0"@"guzzlehttp/guzzle": "7.18.0"@g' composer.json

RUN chown -R www-data:65534 . && chmod -R 0550 .
