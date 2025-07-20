#!/bin/bash
set -e

pushd /var/www/html/

rm index.html
git clone https://github.com/ILIAS-eLearning/ILIAS.git . --single-branch
git checkout release_9

composer install --no-dev
npm clean-install --omit=dev --ignore-scripts

popd
