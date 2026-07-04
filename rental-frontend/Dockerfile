FROM node:20-alpine

WORKDIR /app

# Copy package files và install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy toàn bộ source code
COPY . .

EXPOSE 5173

# Chạy Vite dev server, --host để lắng nghe trên 0.0.0.0 (cần thiết trong Docker)
CMD ["npm", "run", "dev", "--", "--host"]
