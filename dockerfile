# Step 1: Use Node base image
FROM node:20-alpine

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy dependency files first (for caching)
COPY package*.json ./

# Step 4: Install dependencies
RUN npm ci

# Step 5: Copy all project files
COPY . .

# Step 6: Build the Vite app
RUN npm run build

# Step 7: Expose Vite preview port
EXPOSE 4173

# Step 8: Run Vite preview server
CMD ["npm", "run", "preview", "--", "--host", "0.0.0.0"]
