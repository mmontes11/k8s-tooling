#!/bin/bash

set -eo pipefail

source <(curl -s source https://raw.githubusercontent.com/mmontes11/k8s-scripts/main/lib.sh)

ARCH=$(get_architecture)
if [ -z $ARCH ]; then
  echo "Architecture not supported"
  exit 1
fi

log "Installing trivy..."
TRIVY_VERSION=${TRIVY_VERSION:-0.77.0}
if [ "$ARCH" = "arm64" ]; then
  TRIVY_ARCH=ARM64
else
  TRIVY_ARCH=64bit
fi
TRIVY_URL=https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.tar.gz
install_tar trivy $TRIVY_URL

log "Installing skopeo..."
# skopeo does not publish release binaries upstream, so they are fetched
# from lework/skopeo-binary, which builds skopeo from the upstream sources
# for every skopeo release.
SKOPEO_VERSION=${SKOPEO_VERSION:-v1.24.1}
SKOPEO_URL=https://github.com/lework/skopeo-binary/releases/download/$SKOPEO_VERSION/skopeo-linux-$ARCH
install_bin skopeo $SKOPEO_URL

log "Installing oras..."
ORAS_VERSION=${ORAS_VERSION:-1.5.0}
ORAS_URL=https://github.com/oras-project/oras/releases/download/v${ORAS_VERSION}/oras_${ORAS_VERSION}_linux_$ARCH.tar.gz
install_tar oras $ORAS_URL

log "Installing crane..."
CRANE_VERSION=${CRANE_VERSION:-0.22.1}
if [ "$ARCH" = "amd64" ]; then
  CRANE_ARCH=x86_64
else
  CRANE_ARCH=$ARCH
fi
CRANE_URL=https://github.com/google/go-containerregistry/releases/download/v${CRANE_VERSION}/go-containerregistry_Linux_${CRANE_ARCH}.tar.gz
install_tar crane $CRANE_URL

log "Done!"