
FROM alpine:3.22

RUN apk update && apk upgrade --no-cache

WORKDIR /app

COPY dist/release.txt ./release.txt

RUN printf '%s\n' \
    '<!doctype html>' \
    '<html><body><h1>Secure Release Lab</h1><pre>' \
    > index.html \
    && cat release.txt >> index.html \
    && printf '%s\n' '</pre></body></html>' >> index.html

EXPOSE 8080

CMD ["busybox", "httpd", "-f", "-p", "8080", "-h", "/app"]
