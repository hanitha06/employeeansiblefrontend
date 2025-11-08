FROM node:18-alpine
WORKDIR /app

# Install git in the alpine image
RUN apk add --no-cache git

# Clone your repo
RUN git clone https://github.com/hanitha00/employeeeansiblefrontend.git .

RUN npm install
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
