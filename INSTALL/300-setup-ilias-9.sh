#!/bin/bash
set -e

pushd /var/www/html/
mv /ilias/9/* .

composer install --no-dev
npm clean-install --omit=dev --ignore-scripts

popd
