FROM mirror.gcr.io/node:23-bookworm AS node-env
RUN chmod 1777 /tmp && mkdir -p /home/nodejs && chmod 1777 /home/nodejs
# A kernel writes relative files to the working directory.
WORKDIR /home/nodejs
