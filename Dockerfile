# Specifies the base image to start the build process from.
FROM node:alpine

# Sets the working directory for subsequent instructions
WORKDIR /app

# Copy package.json and package-lock.json to the working directory (optional-if-present)
COPY package*.json ./

# Install dependencies defined in package.json
RUN npm install

# Copy the rest of the application source code to the container
COPY . .

# Expose port 3000 to allow communication to/from the container
EXPOSE 3000

# Specify the command to run the app and end Dockerfile
CMD ["npm", "start"]