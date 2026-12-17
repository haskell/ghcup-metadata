#!/usr/bin/env bash

RELEASE=$1
shift 1
RELEASE_VER=${RELEASE#v}
DOWNLOAD_DIR="gh-download/MicroHs/${RELEASE}"

url=$1
shift 1

die() {
    (>&2 printf "%s\\n" "$1")
    exit 2
}

[ -z $url ] && die "no url set"

cd "${DOWNLOAD_DIR}/MicroHs-${RELEASE_VER}/dist/" || die "Empty dir"

sftp "$@" $url <<EOF
cd ghcup/unofficial-bindists/mhs

mkdir ${RELEASE_VER}
cd ${RELEASE_VER}
put SHA256SUMS
put SHA256SUMS.sig
put mhs-${RELEASE_VER}-x86_64-freebsd15.tar.gz
EOF

curl -X PURGE https://downloads.haskell.org/~ghcup/unofficial-bindists/mhs/${RELEASE_VER}
curl -X PURGE https://downloads.haskell.org/~ghcup/unofficial-bindists/mhs/${RELEASE_VER}/mhs-${RELEASE_VER}-x86_64-freebsd15.tar.gz

(>&2 echo "All done
")

