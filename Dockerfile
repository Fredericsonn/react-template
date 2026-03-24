FROM node:20-alpine

WORKDIR /app

RUN npm install -g serve
RUN npm install

COPY dist/ .

EXPOSE 3000

CMD ["serve", "-s", ".", "-l", "3000"]