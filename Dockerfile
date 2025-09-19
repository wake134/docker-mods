# syntax=docker/dockerfile:1

FROM scratch

LABEL maintainer="wake"

# copy local files
COPY root/ /
