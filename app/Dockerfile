FROM node:20-alpine

WORKDIR /app

COPY package.json yarn.lock ./

RUN yarn install --legacy-peer-deps

COPY . .

RUN DISABLE_ESLINT_PLUGIN=true yarn build

RUN yarn global add serve

EXPOSE 80

CMD ["serve", "-s", "build", "-l", "80"]



