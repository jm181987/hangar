FROM alpine:3.23 AS assets
RUN apk add --no-cache imagemagick imagemagick-jpeg imagemagick-svg font-dejavu
WORKDIR /build
COPY site/ ./site/
COPY build-assets.sh ./
RUN sh build-assets.sh site

FROM nginx:stable-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=assets /build/site/ /srv/hangar/
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/healthz || exit 1
