#!/bin/bash
set -e

mkdir /ilias
pushd /ilias
git clone --branch release_9 --single-branch https://github.com/ILIAS-eLearning/ILIAS.git 9
popd
