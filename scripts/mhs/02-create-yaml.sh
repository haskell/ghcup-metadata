#!/usr/bin/env bash

set -eu
set -o pipefail

RELEASE=$1
RELEASE_VER=${RELEASE#v}
YAML_VER=${RELEASE_VER//./_}
DOWNLOAD_DIR="gh-download/MicroHs/${RELEASE}"

get_sha() {
    sha256sum "$1" | awk '{ print $1 }'
}

cd "${DOWNLOAD_DIR}"

cat <<EOF > /dev/stdout
      ${RELEASE_VER}:
        viTags:
        - Latest
        - Recommended
        viChangeLog: https://github.com/augustss/MicroHs/blob/master/RELEASE-${RELEASE}.md
        viArch:
          A_64:
            Linux_UnknownLinux:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-linux.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-x86_64-linux.tar.gz")
                dlInstallSpec: *mhs-install-spec
            Linux_Alpine:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-linux-musl.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-x86_64-linux-musl.tar.gz")
                dlInstallSpec: *mhs-install-spec
            FreeBSD:
              '>= 15': &mhs-${YAML_VER}-freebsd15
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-freebsd.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-x86_64-freebsd.tar.gz")
                dlInstallSpec: *mhs-install-spec
              unknown_versioning: *mhs-${YAML_VER}-freebsd15
            Darwin:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-darwin.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-x86_64-darwin.tar.gz")
                dlInstallSpec: *mhs-install-spec
            Windows:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-windows.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-x86_64-windows.tar.gz")
                dlInstallSpec: *mhs-install-spec-win
          A_32:
            Linux_UnknownLinux:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-i386-linux.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-i386-linux.tar.gz")
                dlInstallSpec: *mhs-install-spec
            Linux_Alpine:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-linux-musl.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-x86_64-linux-musl.tar.gz")
                dlInstallSpec: *mhs-install-spec
          A_ARM64:
            Linux_UnknownLinux:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-aarch64-linux.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-aarch64-linux.tar.gz")
                dlInstallSpec: *mhs-install-spec
            Linux_Alpine:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-aarch64-linux-musl.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-aarch64-linux-musl.tar.gz")
                dlInstallSpec: *mhs-install-spec
            Darwin:
              unknown_versioning:
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-aarch64-darwin.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-aarch64-darwin.tar.gz")
                dlInstallSpec: *mhs-install-spec
            FreeBSD:
              '>= 15': &mhs-${YAML_VER}-freebsd15-aarch64
                dlUri: https://github.com/augustss/MicroHs/releases/download/v${RELEASE_VER}/mhs-${RELEASE_VER}-aarch64-freebsd.tar.gz
                dlHash: $(get_sha "mhs-${RELEASE_VER}-aarch64-freebsd.tar.gz")
                dlInstallSpec: *mhs-install-spec
              unknown_versioning: *mhs-${YAML_VER}-freebsd15-aarch64
EOF

(>&2 echo "=========================
All done!
")

