FROM n8nio/n8n:latest
USER root

Run mkdir -p /data/custom_modules && chown -R node:node /data/custom_modules

USER node
WORKDIR /data/custom_modules

RUN npm init -y && npm install pdf-parse cheerio puppeteer pdf2json && cache clean --force

ENV NODE_PATH=/data/custom_modules/node_modules
ENV NODE_FUNCTION_ALLOW_EXTERNAL=pdf-parse,cheerio,puppeteer,pdf2json
ENV NODE_FUNCTION_ALLOW_BUILTIN=*

USER node
WORKDIR /data