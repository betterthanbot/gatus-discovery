.PHONY: gatus
GATUS_DISCOVERY_VERSION := 1.0.0-rc3

podman-build:
	podman build \
	--build-arg OC_VERSION=4.21 \
	--platform linux/amd64 \
	-t quay.io/rhn-support-gong/gatus-discovery:$(GATUS_DISCOVERY_VERSION) \
	-f Dockerfile .

podman-push:
	podman push quay.io/rhn-support-gong/gatus-discovery:$(GATUS_DISCOVERY_VERSION)