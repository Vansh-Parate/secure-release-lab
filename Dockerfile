
FROM alpine:3.22

WORKDIR /app

COPY dist/release.txt ./release.txt

CMD ["cat", "/app/release.txt"]
