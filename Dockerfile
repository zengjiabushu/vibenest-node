# VibeNest deploy for the stock eooce nodejs app (public original files).
# UUID is NOT baked in — set it as an env var in the VibeNest panel at deploy time.
FROM node:20-slim
RUN apt-get update && apt-get install -y --no-install-recommends curl openssl ca-certificates unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY index.js ./
ENV FILE_PATH=.npm SUB_PATH=sub
EXPOSE 3000
CMD ["node", "index.js"]
