# 1. Use Node.js Alpine as base image
FROM node:20-alpine

# 2. Set working directory
WORKDIR /server

# 3. Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# 4. Copy the rest of the app
COPY . .

# 5. Expose the Medusa API port
EXPOSE 9000

# 6. Run the Medusa server in production mode
CMD ["npm", "run", "start"]
