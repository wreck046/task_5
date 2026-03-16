FROM node:16-alpine

# set working directory
WORKDIR /app

# copy package.json
COPY package*.json ./

# install dependencies
RUN npm install

# copy source code
COPY . .

# expose port
EXPOSE 8081

# run vue dev server
CMD ["npm", "run", "serve"]