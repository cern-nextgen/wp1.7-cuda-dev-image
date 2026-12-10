ARG CUDA_VERSION=13.1.0

FROM nvidia/cuda:${CUDA_VERSION}-devel-rockylinux10

ARG CUDA_VERSION
ARG NSYS_VERSION=2026.6.1

LABEL org.opencontainers.image.title="CUDA SDK (Rocky Linux 10)" \
      org.opencontainers.image.version="${CUDA_VERSION}"

RUN rpm --import https://developer.nvidia.com/w/devtools/repos/rhel10/x86_64/nvidia.pub && \
    dnf install -y 'dnf-command(config-manager)' && \
    dnf config-manager --add-repo https://developer.nvidia.com/w/devtools/repos/rhel10/x86_64 && \
    dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo && \
    dnf install -y \
        cmake \
        diffutils \
        environment-modules \
        gh \
        git \
        nsight-systems-cli-${NSYS_VERSION} \
        python3-pip \
        which \
        xz && \
    dnf clean all && \
    rm -rf /var/cache/dnf /var/lib/dnf/history* /var/log/*
