#!/bin/bash
# Note: we are installing nodejs via nodesource since we we do not want to deal with users and shells

curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs
