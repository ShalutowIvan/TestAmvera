FROM alpine:latest
RUN apk add --no-cache ca-certificates unzip wget
# Скачиваем актуальную версию PocketBase
RUN wget https://github.com \
    && unzip pocketbase_0.22.21_linux_amd64.zip \
    && chmod +x /pocketbase
# Открываем порт 8080
EXPOSE 8080
# Запускаем с сохранением данных в папку /pb_data
CMD ["/pocketbase", "serve", "--http=0.0.0.0:8080", "--dir=/pb_data"]
