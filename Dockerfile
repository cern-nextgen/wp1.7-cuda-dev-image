ARG CUDA_VERSION=13.1.0

FROM nvidia/cuda:${CUDA_VERSION}-devel-rockylinux10

ARG CUDA_VERSION

LABEL org.opencontainers.image.title="CUDA SDK (Rocky Linux 10)" \
      org.opencontainers.image.version="${CUDA_VERSION}"

RUN dnf upgrade -y --setopt=install_weak_deps=False && \
    dnf install -y dnf-plugins-core epel-release && \
    dnf config-manager --set-enabled crb && \
    dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo && \
    dnf install -y \
        cmake \
        diffutils \
        environment-modules \
        gh \
        git \
        python3-pip \
        which \
        xz && \
    dnf install --nogpgcheck -y nsight-systems-cli-2026.6.1 && \
    dnf clean all && \
    rm -rf /var/cache/dnf /var/lib/dnf/history* /var/log/*

WORKDIR /workspace
CMD ["/bin/bash"]
