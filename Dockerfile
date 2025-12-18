FROM alpine:3.23.2

RUN apk add --no-cache nfs-utils

ENTRYPOINT ["/bin/sh", "-c", "trap 'kill 0' TERM; while true; do sleep 3600 & wait $!; done"]