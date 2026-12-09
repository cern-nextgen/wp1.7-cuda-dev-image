ARG CUDA_VERSION=13.1.2

FROM nvidia/cuda:${CUDA_VERSION}-devel-rockylinux9

ARG CUDA_VERSION

LABEL org.opencontainers.image.title="CUDA SDK (Rocky Linux 9)" \
      org.opencontainers.image.version="${CUDA_VERSION}"

RUN dnf upgrade -y --setopt=install_weak_deps=False && \
    dnf install -y dnf-plugins-core epel-release && \
    dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo && \
    dnf install -y diffutils environment-modules gh git pip which xz && \
    dnf clean all && \
    rm -rf /var/cache/dnf /var/lib/dnf/history* /var/log/*

WORKDIR /workspace
CMD ["/bin/bash"]
