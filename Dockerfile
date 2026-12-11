# Init Example Database World on PostgreSQL
ARG POSTGRES_TAG=19.0
FROM postgres:$POSTGRES_TAG

ENV POSTGRES_USER=world
ENV POSTGRES_DB=world-db

# Copier les scripts SQL dans : 
COPY scripts/*.sql /docker-entrypoint-initdb.d/
COPY scripts/*.csv /docker-entrypoint-initdb.d/

# Copier les scripts d'init dans : 
#ADD scripts/*.sh /docker-entrypoint-initdb.d/

COPY docker-healthcheck /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-healthcheck

USER postgres

# Use explicitly default values for interval, timeout, etc. (https://docs.docker.com/reference/dockerfile/#healthcheck)
HEALTHCHECK --interval=30s \
    --timeout=30s \
    --start-period=0s \
    --start-interval=5s \
    --retries=3 \
    CMD ["docker-healthcheck"]
