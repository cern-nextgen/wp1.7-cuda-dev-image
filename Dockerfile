FROM nvidia/cuda:13.1.2-devel-rockylinux9

RUN dnf install -y git diffutils environment-modules which && \
    dnf clean all && \
    rm -rf /var/cache/dnf /var/lib/dnf/history* /var/log/*

WORKDIR /workspace
CMD ["/bin/bash"]
