FROM alpine:3.20
ARG MTG_VERSION=2.1.7
RUN apk add --no-cache ca-certificates wget tar \
 && wget -qO /tmp/mtg.tgz https://github.com/9seconds/mtg/releases/download/v${MTG_VERSION}/mtg-${MTG_VERSION}-linux-amd64.tar.gz \
 && tar -xzf /tmp/mtg.tgz -C /tmp \
 && mv /tmp/mtg-${MTG_VERSION}-linux-amd64/mtg /usr/local/bin/mtg \
 && chmod +x /usr/local/bin/mtg \
 && rm -rf /tmp/*
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 3128
CMD ["/start.sh"]
