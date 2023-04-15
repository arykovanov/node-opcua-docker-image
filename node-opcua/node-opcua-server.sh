#!/bin/bash

if [ -n "$OPCUA_PORT" ]; then
    node /node-opcua/node_modules/.bin/simple_server -a $OPCUA_HOSTNAME -p $OPCUA_PORT $@
else
    node /node-opcua/node_modules/.bin/simple_server $@
fi
