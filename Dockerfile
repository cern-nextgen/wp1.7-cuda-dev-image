ARG CUDA_VERSION=13.1.2

FROM nvidia/cuda:${CUDA_VERSION}-devel-rockylinux10

ARG CUDA_VERSION

LABEL org.opencontainers.image.title="CUDA SDK (Rocky Linux 10)" \
      org.opencontainers.image.version="${CUDA_VERSION}"

RUN dnf upgrade -y --setopt=install_weak_deps=False && \
    dnf install -y dnf5-plugins epel-release && \
    dnf config-manager setopt crb.enabled=1 && \
    dnf config-manager addrepo --from-repofile=https://cli.github.com/packages/rpm/gh-cli.repo && \
    dnf install -y \
        diffutils \
        environment-modules \
        gh \
        git \
        python3-pip \
        which \
        xz && \
    dnf clean all && \
    rm -rf /var/cache/dnf /var/lib/dnf/history* /usr/lib/sysimage/libdnf5/transaction_history* /var/log/*

WORKDIR /workspace
CMD ["/bin/bash"]
