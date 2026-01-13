FROM eclipse-temurin:25

RUN apt update && apt upgrade -y && apt install -y wget unzip

ARG USERNAME=ubuntu

RUN mkdir -p /hytale
RUN chown -R $USERNAME:$USERNAME /hytale

USER $USERNAME

VOLUME ["/hytale"]

ADD --chmod=0755 start.sh /start.sh

WORKDIR /

EXPOSE 5520/udp

ENTRYPOINT ["bash", "/start.sh"]
