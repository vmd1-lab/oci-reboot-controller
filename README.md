# oci-reboot-controller

A small Kubernetes controller that resets OCI instances whose node stays NotReady, and honours
`nodectl hard-reset` requests.

The image is published to `ghcr.io/vmd1-lab/oci-reboot-controller` (`linux/amd64` and `linux/arm64`, tags `:latest`
and `:<commit-sha>`), built by the [shared workflow](https://github.com/vmd1-lab/.github/blob/main/.github/workflows/image.yaml).

Its deployment manifests (RBAC and Deployment) live with the rest of the cluster, in
[vmd1-lab/kubernetes](https://github.com/vmd1-lab/kubernetes/tree/main/resources/oci/oci-reboot).
