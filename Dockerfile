FROM alpine:latest

RUN apk add --no-cache curl

RUN curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    && unzip xray.zip -d /xray \
    && chmod +x /xray/xray

COPY config.json /xray/config.json

CMD ["/xray/xray", "-config", "/xray/config.json"]
