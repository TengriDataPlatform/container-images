#!/bin/sh
# cspell:ignore ipykernel tngri altair matplotlib pyiceberg
set -eu
mkdir -p /home/python/packages
pip wheel --no-deps -w /home/python/packages \
  git+https://github.com/TengriDataPlatform/tngri_client.git
# The runtime installs the packages of this manifest into every kernel venv
# and falls back to tngri alone when the file is absent.
install -m 0644 /files/extra-requirements.txt /home/python/packages/
pip download -d /home/python/packages --find-links /home/python/packages \
  -r /home/python/packages/extra-requirements.txt ipykernel
mkdir -p /home/python
chmod 1777 /tmp
chmod 1777 /home/python
# cleanup
rm -Rf /usr/share/doc /usr/share/man /var/lib/apt/lists/* /root/.cache/pip /files
