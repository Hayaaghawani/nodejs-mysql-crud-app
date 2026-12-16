
# 1. Choose the base image
FROM node:22-alpine

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy dependency definitions
COPY package*.json ./

# 4. Install dependencies
RUN npm ci

# 5. Copy the application files
COPY . .

# 6. Document the application port
EXPOSE 3000

# 7. Start the application
CMD ["npm", "start"]
