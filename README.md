# 🧰 k8s-tooling
[![CI](https://github.com/mmontes11/k8s-tooling/actions/workflows/ci.yml/badge.svg)](https://github.com/mmontes11/k8s-tooling/actions/workflows/ci.yml)
[![Bump version](https://github.com/mmontes11/k8s-scripts/actions/workflows/bump-version.yml/badge.svg)](https://github.com/mmontes11/k8s-scripts/actions/workflows/bump-version.yml)
[![Release](https://github.com/mmontes11/k8s-tooling/actions/workflows/release.yml/badge.svg)](https://github.com/mmontes11/k8s-tooling/actions/workflows/release.yml)

Kurated Kubernetes tooling installable with one-liner command.

### Tooling
- [cilium](https://github.com/cilium/cilium-cli)
- [cmctl](https://github.com/cert-manager/cmctl)
- [crane](https://github.com/google/go-containerregistry)
- [flux](https://github.com/fluxcd/flux2)
- [helm](https://github.com/helm/helm)
- [k9s](https://github.com/derailed/k9s)
- [kind](https://github.com/kubernetes-sigs/kind/)
- [kopia](https://github.com/kopia/kopia)
- [krew](https://krew.sigs.k8s.io/)
- [krr](https://github.com/robusta-dev/krr)
- [kubeadm-join-config](https://github.com/mmontes11/k8s-bootstrap/blob/main/cmd/kubeadm-join-config/main.go)
- [kubebuilder](https://github.com/kubernetes-sigs/kubebuilder)
- [kubectl](https://github.com/kubernetes/kubectl)
- [kubectx + kubens](https://github.com/ahmetb/kubectx)
- [kubeseal](https://github.com/bitnami/sealed-secrets)
- [kubestr](https://github.com/kastenhq/kubestr)
- [kustomize](https://github.com/kubernetes-sigs/kustomize)
- [mc](https://github.com/minio/mc)
- [oc](https://github.com/openshift/oc)
- [openshift-local](https://developers.redhat.com/products/openshift-local/overview)
- [operator-sdk](https://github.com/operator-framework/operator-sdk)
- [opm](https://github.com/operator-framework/operator-registry)
- [oras](https://github.com/oras-project/oras)
- [rclone](https://github.com/rclone/rclone)
- [skopeo](https://github.com/podman-container-tools/skopeo)
- [talos-config](https://github.com/mmontes11/k8s-bootstrap/blob/main/cmd/talos-config/main.go)
- [talosctl](https://github.com/siderolabs/talos/releases)
- [tekton](https://github.com/tektoncd/cli)
- [trivy](https://github.com/aquasecurity/trivy)
- [vcluster](https://github.com/loft-sh/vcluster)
- [warp](https://github.com/minio/warp)
- [weed (SeaweedFS)](https://github.com/seaweedfs/seaweedfs)
- [yq](https://github.com/mikefarah/yq)

### ☸️ Kubernetes

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/kubernetes.sh | sudo bash -s -
``` 

### ⛑️ Openshift

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/openshift.sh | sudo bash -s -
```

### 🐶 k9s

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/k9s.sh | sudo bash -s -
``` 

[k9s](https://github.com/derailed/k9s) is also installed by the [Kubernetes](#kubernetes) installation flavour.

By default, k9s is configured with the `nord` theme. To use a different [theme](https://github.com/derailed/k9s/tree/master/skins) (built-in or custom), set the `K9S_SKIN` variable. It works with the [k9s](#k9s) one-liner and with the [Kubernetes](#kubernetes) flavour, where it propagates to the underlying `k9s.sh`:

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/k9s.sh | sudo K9S_SKIN=dracula bash -s -
```

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/kubernetes.sh | sudo K9S_SKIN=dracula bash -s -
```

Or export it before running the installation (see [Override versions](#override-versions)):

```bash
export K9S_SKIN=dracula
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/kubernetes.sh | sudo --preserve-env bash -s -
```

### 💾 Storage

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/storage.sh | sudo bash -s -
```

### 📦 Container

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/container.sh | sudo bash -s -
```

Installs [trivy](https://github.com/aquasecurity/trivy), [skopeo](https://github.com/podman-container-tools/skopeo), [oras](https://github.com/oras-project/oras) and [crane](https://github.com/google/go-containerregistry).

These tools are also installed by the [Kubernetes](#kubernetes) installation flavour.

### 🧩 krew

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/krew.sh | bash -s -
``` 

After installing, please add the following line to your `.bashrc`/`.zshrc`:
```bash
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"
```

[krew](https://krew.sigs.k8s.io/) is also installed by the [Kubernetes](#kubernetes) installation flavour.

### Override versions

```bash
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/kubernetes.sh | sudo KUBECTL_VERSION=v1.25.4 bash -s -
``` 
```bash
export KUBECTL_VERSION=v1.25.4
export KIND_VERSION=v0.16.0
curl -sfL https://raw.githubusercontent.com/mmontes11/k8s-tooling/main/kubernetes.sh | sudo --preserve-env bash -s -
``` 
