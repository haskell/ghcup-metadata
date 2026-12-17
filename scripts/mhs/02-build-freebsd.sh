#!/usr/bin/env bash

set -eu
set -o pipefail

RELEASE=$1
RELEASE_VER=${RELEASE#v}
DOWNLOAD_DIR="gh-download/MicroHs/${RELEASE}"

cd "${DOWNLOAD_DIR}"

tmp_dir=$(mktemp -d)
tar xf "MicroHs-${RELEASE_VER}.tar.gz"
cd "MicroHs-${RELEASE_VER}"
gmake "MCABAL=${tmp_dir}" MHSGMPCCLIBS="-lstdthreads" install
export MCABAL="${tmp_dir}"
sh ./.github/bindist.sh x86_64-freebsd15 "${RELEASE}"
cd dist
sha256sum * > SHA256SUMS
gpg --detach-sign -u hasufell@posteo.de SHA256SUMS


(>&2 echo "=========================
Now run:
  bash ./scripts/mhs/03-create-yaml.sh "${RELEASE}"
")

