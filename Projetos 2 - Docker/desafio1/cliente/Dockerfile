FROM alpine:latest
RUN apk add --no-cache curl bash
WORKDIR /app
COPY script.sh .
RUN dos2unix script.sh && chmod +x script.sh
CMD ["/bin/bash", "./script.sh"]