FROM node:18-alpine
WORKDIR /usr/src/app
COPY app/package.json ./
RUN npm ci --only=production
COPY app/ .
EXPOSE 3000
HEALTHCHECK --interval=10s --timeout=3s CMD wget -q -O- http://localhost:3000/health || exit 1
CMD ["node", "server.js"]
