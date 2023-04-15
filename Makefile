all: push

push: build
	docker push --all-tags treww/node-opcua

build:
	docker build . -t treww/node-opcua:2.82.0 -t treww/node-opcua:latest
