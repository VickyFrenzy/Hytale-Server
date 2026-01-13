#!/bin/sh

cd /tmp

# Download and extract the latest Hytale Downloader
wget https://downloader.hytale.com/hytale-downloader.zip -O hytale-downloader.zip \
    && unzip -o hytale-downloader.zip && rm hytale-downloader.zip \
    && rm hytale-downloader-windows-amd64.exe QUICKSTART.md \
    && mv -f hytale-downloader-linux-amd64 /hytale

cd /hytale
chmod +x hytale-downloader-linux-amd64 \
    && ./hytale-downloader-linux-amd64 -download-path latest.zip \
    && unzip -o latest.zip && rm latest.zip

java -jar Server/HytaleServer.jar --assets Assets.zip

exit
