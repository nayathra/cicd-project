FROM node:18

WORKDIR /app

# Copy the app folder into /app/app inside container
COPY app ./app

# Install dependencies inside container
WORKDIR /app/app
RUN npm install

# App runs on port 3000
EXPOSE 3000

# Start the server
CMD ["node", "server.js"]