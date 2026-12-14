FROM node:24-bookworm-slim
WORKDIR /app
# The archive contains the built client, server, notices and the two runtime dependencies.
ADD ascension.tar.gz /app/
ENV NODE_ENV=production HOST=0.0.0.0 SECURE_COOKIE=1
CMD ["node", "start.mjs"]
