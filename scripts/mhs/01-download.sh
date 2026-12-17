#!/usr/bin/env bash

set -eu
set -o pipefail

RELEASE=$1
DOWNLOAD_DIR="gh-download/MicroHs/${RELEASE}"

get_sha() {
    sha256sum "$1" | awk '{ print $1 }'
}

if ! [ -e "${DOWNLOAD_DIR}" ] ; then
	gh release download -R augustss/MicroHs -D "${DOWNLOAD_DIR}" "${RELEASE}"
    gh release download -R augustss/MicroHs -D "${DOWNLOAD_DIR}" "${RELEASE}" --archive=tar.gz
	cd "${DOWNLOAD_DIR}"
	rm *.sha256
	rm *.yaml
fi

(>&2 echo "=========================
Now run:
  sh ./scripts/mhs/02-build-freebsd.sh "${RELEASE}"
")

