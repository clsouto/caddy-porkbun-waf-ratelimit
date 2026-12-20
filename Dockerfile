FROM caddy:builder AS builder

# Plugin versions. The workflow pins these to the current upstream versions,
# so a new upstream version changes the build arguments and busts the layer cache.
ARG PORKBUN_VERSION=latest
ARG CORAZA_REF=latest
ARG RATELIMIT_VERSION=latest

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    xcaddy build \
      --with github.com/caddy-dns/porkbun@${PORKBUN_VERSION} \
      --with github.com/corazawaf/coraza-caddy/v2@${CORAZA_REF} \
      --with github.com/mholt/caddy-ratelimit@${RATELIMIT_VERSION}

FROM caddy:latest

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
