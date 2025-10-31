#!/bin/bash
set -e

echo "🔧 ChronoForge OS Image Suite Installer"
echo "📦 Installing full toolchain for custom OS image creation..."

# Copyright Header
echo "/*"
echo " * Copyright © 2025 Devin B. Royal."
echo " * All Rights Reserved."
echo " */"

# Ensure Homebrew is installed
if ! command -v brew &>/dev/null; then
  echo "🍺 Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

brew update && brew upgrade

# 🧱 Core Build Tools
brew install gcc make cmake ninja autoconf automake libtool pkg-config

# 🧰 Filesystem + Image Creation
brew install e2fsprogs mtools dosfstools squashfs-tools xorriso genisoimage gptfdisk parted

# 📦 Compression + Packaging
brew install tar gzip bzip2 xz zstd cpio

# 🧨 Bootloader + ISO Tools
brew install syslinux grub coreutils

# 🖥️ Virtualization + Containerization
brew install qemu docker packer virtualbox

# 🧬 Kernel + Init System Support
brew install bc openssl libelf libuv

# 🛠️ Embedded + Distro Builders
brew install yocto-project buildroot debootstrap

# 🧪 LFS + Source Compilation
brew install gawk texinfo bison flex

# 🧾 SBOM + Signing
brew install cyclonedx-bom cosign gpg

# 🧠 Git + Git LFS
brew install git git-lfs
git lfs install

# 🖼️ GUI Tools for ISO Editing + Visualization
brew install gparted etcher kdiff3 meld

# 🧪 Image Signing Automation
echo "🔐 Setting up cosign for image signing..."
cosign generate-key-pair
echo "✅ Cosign keys generated (cosign.key, cosign.pub)"

# 🧬 Full Build Pipeline Scaffolding
mkdir -p ~/ChronoForge-Pipeline/{src,build,output,keys,logs}
echo "📁 Created pipeline directories: src, build, output, keys, logs"

# 🧾 Sample Makefile for Buildroot
cat <<EOF > ~/ChronoForge-Pipeline/Makefile
all:
\t@echo "🔧 Starting full image build..."
\tcd src && make
\t@echo "📦 Packaging image..."
\ttar -czf ../output/ChronoForge.tar.gz build/
\t@echo "🔐 Signing image..."
\tcosign sign-blob ../output/ChronoForge.tar.gz --key ../keys/cosign.key
EOF

echo "✅ ChronoForge OS image suite installed and scaffolded successfully."
