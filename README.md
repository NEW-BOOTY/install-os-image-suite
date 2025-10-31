# ChronoForge OS Image Suite

ChronoForge is a self-repairing, enterprise-grade meta-builder that scaffolds secure, multi-language automation frameworks and custom OS images for any Fortune-500 technology stack. This suite installs all necessary tools to build, package, sign, and distribute production-ready operating system images across desktop, embedded, server, and air-gapped environments.

## 🚀 Features

- Full toolchain for ISO creation, disk imaging, and filesystem packaging
- Embedded and server-grade OS builders (Yocto, Buildroot, debootstrap)
- SBOM generation and image signing with Cosign
- GUI tools for partitioning, flashing, and diffing
- Scaffolding for reproducible build pipelines
- Compatible with Docker, QEMU, VirtualBox, and Packer

## 📦 Installed Tools

Includes:
- Build tools: `gcc`, `make`, `cmake`, `ninja`, `autoconf`, `automake`
- Filesystem/image: `e2fsprogs`, `squashfs-tools`, `xorriso`, `genisoimage`
- Compression: `tar`, `gzip`, `xz`, `zstd`, `cpio`
- Bootloaders: `grub`, `syslinux`
- Virtualization: `docker`, `qemu`, `packer`, `virtualbox`
- Embedded: `yocto-project`, `buildroot`, `debootstrap`
- Signing: `cosign`, `cyclonedx-bom`, `gpg`
- GUI: `gparted`, `etcher`, `kdiff3`, `meld`

## 🧠 Usage

```bash
chmod +x install-os-image-suite.sh
./install-os-image-suite.sh
This will install all dependencies and scaffold a build pipeline at ~/ChronoForge-Pipeline
