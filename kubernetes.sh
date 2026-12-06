#!/bin/bash

set -eo pipefail

source <(curl -s source https://raw.githubusercontent.com/mmontes11/k8s-scripts/main/lib.sh)

USER_HOME=$(get_user_home)
USER=$(get_username)
ARCH=$(get_architecture)
if [ -z $ARCH ]; then
  echo "Architecture not supported"
  exit 1
fi

log "Installing kubectl..."
KUBECTL_VERSION=${KUBECTL_VERSION:-v1.37.3}
KUBECTL_URL=https://dl.k8s.io/release/$KUBECTL_VERSION/bin/linux/$ARCH/kubectl
install_bin kubectl $KUBECTL_URL

log "Installing helm..."
HELM_VERSION=${HELM_VERSION:-v3.22.1}
HELM_URL=https://get.helm.sh/helm-$HELM_VERSION-linux-$ARCH.tar.gz
install_tar helm $HELM_URL linux-$ARCH

log "Installing kubectx + kubens..."
KUBECTX_VERSION=${KUBECTX_VERSION:-v0.11.0}
KUBECTX_URL=https://github.com/ahmetb/kubectx/releases/download/$KUBECTX_VERSION/kubectx
install_bin kubectx $KUBECTX_URL
KUBENS_URL=https://github.com/ahmetb/kubectx/releases/download/$KUBECTX_VERSION/kubens
install_bin kubens $KUBENS_URL

log "Installing kind..."
KIND_VERSION=${KIND_VERSION:-v0.33.0}
KIND_URL=https://kind.sigs.k8s.io/dl/$KIND_VERSION/kind-linux-$ARCH
install_bin kind $KIND_URL

log "Installing kustomize..."
KUSMTOMIZE_URL=${KUSMTOMIZE_URL:-https://github.com/kubernetes-sigs/kustomize/releases/download/kustomize%2Fv5.4.3/kustomize_v5.4.3_linux_$ARCH.tar.gz}
install_tar kustomize $KUSMTOMIZE_URL

log "Installing kubebuilder..."
KUBEBUILDER_VERSION=${KUBEBUILDER_VERSION:-v4.16.0}
KUBEBUILDER_URL=https://github.com/kubernetes-sigs/kubebuilder/releases/download/$KUBEBUILDER_VERSION/kubebuilder_linux_$ARCH
install_bin kubebuilder $KUBEBUILDER_URL

log "Installing clusterctl..."
CLUSTERCTL_VERSION=${CLUSTERCTL_VERSION:-v1.14.4}
CLUSTERCTL_URL=https://github.com/kubernetes-sigs/cluster-api/releases/download/$CLUSTERCTL_VERSION/clusterctl-linux-$ARCH
install_bin clusterctl $CLUSTERCTL_URL

log "Installing kubeadm-join-config..."
KUBEADM_JOIN_CONFIG_VERSION=${KUBEADM_JOIN_CONFIG:-0.1.0}
KUBEADM_JOIN_CONFIG_URL=https://github.com/mmontes11/k8s-bootstrap/releases/download/v${KUBEADM_JOIN_CONFIG_VERSION}/kubeadm-join-config_${KUBEADM_JOIN_CONFIG_VERSION}_${ARCH}
install_bin kubeadm-join-config $KUBEADM_JOIN_CONFIG_URL

log "Installing talos-config..."
TALOS_CONFIG_VERSION=${TALOS_CONFIG_VERSION:-0.2.0}
TALOS_CONFIG_URL=https://github.com/mmontes11/k8s-bootstrap/releases/download/v${TALOS_CONFIG_VERSION}/talos-config_${TALOS_CONFIG_VERSION}_${ARCH}
install_bin talos-config $TALOS_CONFIG_URL

log "Installing cilium..."
CILIUM_VERSION=${CILIUM_VERSION:-v0.20.3}
CILIUM_URL=${CILIUM_URL:-https://github.com/cilium/cilium-cli/releases/download/$CILIUM_VERSION/cilium-linux-$ARCH.tar.gz}
install_tar cilium $CILIUM_URL

log "Installing flux..."
FLUX_VERSION=${FLUX_VERSION:-2.10.1}
FLUX_URL=https://github.com/fluxcd/flux2/releases/download/v${FLUX_VERSION}/flux_${FLUX_VERSION}_linux_$ARCH.tar.gz
install_tar flux $FLUX_URL

log "Installing cmctl..."
CM_VERSION=${CM_VERSION:-v2.6.2}
CM_URL=https://github.com/cert-manager/cmctl/releases/download/$CM_VERSION/cmctl_linux_$ARCH.tar.gz
install_tar cmctl $CM_URL

log "Installing kubeseal..."
KUBESEAL_VERSION=${KUBESEAL_VERSION:-0.41.2}
KUBESEAL_URL=https://github.com/bitnami/sealed-secrets/releases/download/v$KUBESEAL_VERSION/kubeseal-$KUBESEAL_VERSION-linux-$ARCH.tar.gz
install_tar kubeseal $KUBESEAL_URL

log "Installing vcluster..."
VCLUSTER_VERSION=${VCLUSTER_VERSION:-v0.38.0}
VCLUSTER_URL=https://github.com/loft-sh/vcluster/releases/download/$VCLUSTER_VERSION/vcluster-linux-$ARCH
install_bin vcluster $VCLUSTER_URL

log "Installing talosctl..."
TALOS_VERSION=${TALOS_VERSION:-v1.14.7}
TALOS_URL=https://github.com/siderolabs/talos/releases/download/$TALOS_VERSION/talosctl-linux-$ARCH 
install_bin talosctl $TALOS_URL

log "Installing yq..."
YQ_VERSION=${YQ_VERSION:-v4.54.3}
YQ_URL=https://github.com/mikefarah/yq/releases/download/$YQ_VERSION/yq_linux_$ARCH
install_bin yq $YQ_URL

log "Installing krr..."
KRR_VERSION=${KRR_VERSION:-v1.31.3}
KRR_URL="https://github.com/robusta-dev/krr/releases/download/${KRR_VERSION}/krr-ubuntu-latest-${KRR_VERSION}.zip"
TMP_DIR=$(mktemp -d)
curl -sSLo "$TMP_DIR/krr.zip" "$KRR_URL"  
unzip -q "$TMP_DIR/krr.zip" -d "$TMP_DIR"
rm -rf /opt/krr
rm -rf /usr/local/bin/krr
mv $TMP_DIR/krr /opt
ln -s /opt/krr/krr /usr/local/bin/krr
rm -rf "$TMP_DIR"

log "Installing trivy..."
TRIVY_VERSION=${TRIVY_VERSION:-0.77.0}
if [ "$ARCH" = "arm64" ]; then
  TRIVY_ARCH=ARM64
else
  TRIVY_ARCH=64bit
fi
TRIVY_URL=https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.tar.gz
install_tar trivy $TRIVY_URL

# # k9s
# K9S_SKIN, when set, propagates to k9s.sh and is applied there to the deployed config
source <(curl -s https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/k9s.sh) -y

# # krew
sudo -u $USER bash -c 'curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/krew.sh | bash'

# # storage
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/storage.sh | bash