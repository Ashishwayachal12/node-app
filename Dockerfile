# Node.js Dockerfile
#base image 
FROM node:12.2.0-alpine
#set working directory
WORKDIR /node

#copy project files
COPY . .
#install dependencies and run tests
RUN npm install
RUN npm run test
#expose port and start application
EXPOSE 8000
#start command
CMD [ "node","app.js" ]
