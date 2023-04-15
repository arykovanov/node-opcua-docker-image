FROM ubuntu:focal

RUN apt-get update \
    && apt-get install -y --no-install-recommends npm \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /node-opcua
COPY node-opcua/* /node-opcua/
RUN npm install node-opcua-samples@2.82.0 --unsafe-perms && chmod a+x /node-opcua/node_modules/.bin/simple_server
ENTRYPOINT ["/node-opcua/node-opcua-server.sh"]
