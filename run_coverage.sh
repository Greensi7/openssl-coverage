#!/usr/bin/env bash
set -Eeuo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
root="$PWD"
openssl="$root/openssl"

report_name=temp
coverage="$root/coverage/$report_name"

fuzzers=(
    acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct
    decoder dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12
    provider punycode quic-client quic-lcidm quic-rcidm
    quic-server quic-srtm server slh-dsa smime v3name x509
)

(cd "$openssl" && bash "$root/build.sh")

cd "$openssl/fuzz"
for fuzzer in "${fuzzers[@]}"; do
    if [[ ! -x "./$fuzzer" || ! -d "corpora/$fuzzer" ]]; then
        printf 'Missing fuzzer executable or corpus for %s\n' "$fuzzer" >&2
        exit 1
    fi
    python3 helper.py "$fuzzer" -runs=0
done

mkdir -p "$coverage"
lcov --capture --all --directory "$openssl" --output-file "$coverage/coverage.info" \
    --include "$openssl/crypto/*" --include "$openssl/include/*" \
    --include "$openssl/providers/*" --include "$openssl/ssl/*" \
    --gcov-tool llvm-cov --gcov-tool gcov
genhtml "$coverage/coverage.info" --output-directory "$coverage/html" \
    --hierarchical --title "OpenSSL fuzz coverage: openssl ($report_name)"
printf 'Coverage report: %s/html/index.html\n' "$coverage"
