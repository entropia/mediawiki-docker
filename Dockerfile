FROM ghcr.io/entropia/mediawiki-extension-bundle-base:REL1_47@sha256:6692439b530a0c3fa1138ef1546f5d1a7d22acbcc2a8a29f71b717ce7861d8d5 AS extension-base
FROM composer:2.11.4@sha256:e9b7acaf51666397cca0df2e570b7e1bf01a3bb8154737244025b6e215baaa0e AS composer
FROM mediawiki:1.47@sha256:e2e3e9db737b3a24720bd381ebcca2952b211a1637f32a546e426ff4af40efae AS mediawiki-base

COPY --from=composer /usr/bin/composer /usr/bin/composer
COPY --from=extension-base extensions /var/www/html/extensions
COPY --from=extension-base skins /var/www/html/skins

WORKDIR /var/www/html

RUN apt-get update && apt-get install -y --no-install-recommends zip unzip libzip-dev && docker-php-ext-install zip
RUN for d in extensions/*/ skins/*/; do [ -f "$d/composer.json" ] && (cd "$d" && pwd && composer install --no-dev); done || true

RUN composer install --no-dev

FROM mediawiki:1.47@sha256:e2e3e9db737b3a24720bd381ebcca2952b211a1637f32a546e426ff4af40efae
RUN a2enmod remoteip rewrite

COPY --from=mediawiki-base /var/www/html/extensions /var/www/html/extensions
COPY --from=mediawiki-base /var/www/html/skins /var/www/html/skins
COPY --from=mediawiki-base /var/www/html/vendor /var/www/html/vendor

RUN sed -i 's@"guzzlehttp/guzzle": "7.17.0"@"guzzlehttp/guzzle": "7.18.0"@g' composer.json

RUN chown -R www-data:65534 . && chmod -R 0550 .
