ARG CUDA_VERSION=13.1.2

FROM nvidia/cuda:${CUDA_VERSION}-devel-rockylinux9

ARG CUDA_VERSION

LABEL org.opencontainers.image.title="CUDA SDK (Rocky Linux 9)" \
      org.opencontainers.image.version="${CUDA_VERSION}"

RUN dnf install -y git diffutils environment-modules which xz && \
    dnf clean all && \
    rm -rf /var/cache/dnf /var/lib/dnf/history* /var/log/*

WORKDIR /workspace
CMD ["/bin/bash"]
