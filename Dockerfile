
FROM alpine:3.22

RUN apk update && apk upgrade --no-cache

WORKDIR /app

COPY dist/release.txt ./release.txt

CMD ["cat", "/app/release.txt"]
