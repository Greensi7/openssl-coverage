# OpenSSL fuzz coverage

## Requirements

- Apple Clang 21.0.0 (`clang-2100.1.1.101`). The build uses `clang` and `clang++` on PATH.
- `llvm-cov` on PATH. Used Apple LLVM 21.0.0.
- Python 3 (`python3`) for OpenSSL’s fuzzer helper.  Used Python 3.12.1.
- LCOV with `genhtml`. Used LCOV 2.6-0.
- Bash, Git, Perl, make

## Before running

From the repository root, initialize the pinned OpenSSL submodule and its nested corpus submodule.

```bash
git submodule update --init -- openssl
git -C openssl submodule update --init -- fuzz/corpora
```

Export `CLANG_FUZZ` as the absolute path to the compiled libFuzzer runtime archive that the linker will use. This is the path on this machine. Adjust it for your installation.

```bash
export CLANG_FUZZ=/opt/homebrew/Cellar/llvm/23.1.4/lib/clang/23/lib/darwin/libclang_rt.fuzzer_osx.a
```

## Coverage reports

Each heading matches a directory under `coverage/`. Check out the listed commit in `openssl/`. The 2021 and 2022 commits include the corpus files directly. For all other reports, run `git -C openssl submodule update --init -- fuzz/corpora` after checkout to use that commit’s pinned corpus.

Copy the report’s `report_name` and `fuzzers` assignments into their respective positions in `run_coverage.sh`, then run `./run_coverage.sh` from this directory. The HTML report is at `coverage/<report_name>/html/index.html`.

### 2025

OpenSSL commit `441a2c105c7074502b0dc4ccd4aa2ed11d305556` · 30 fuzzers

```bash
report_name=2025
fuzzers=(
    acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct decoder
    dtlsclient dtlsserver hashtable ml-dsa ml-kem pem provider punycode
    quic-client quic-lcidm quic-rcidm quic-server quic-srtm server slh-dsa
    smime v3name x509
)
```

### 2024

OpenSSL commit `0baa3ac736520c9457c5ef05614fdd54b8dc5515` · 26 fuzzers

```bash
report_name=2024
fuzzers=(
    acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct decoder
    dtlsclient dtlsserver hashtable pem provider punycode quic-client
    quic-lcidm quic-rcidm quic-srtm server smime v3name x509
)
```

### 2023

OpenSSL commit `8a1694f22588c0777d642253ffdc307a61245d51` · 20 fuzzers

```bash
report_name=2023
fuzzers=(
    asn1 asn1parse bignum bndiv client cmp cms conf crl ct decoder pem
    punycode quic-client quic-lcidm quic-srtm server smime v3name x509
)
```

### 2022

OpenSSL commit `43a9e682d80d0abe4ffd0c76d18c43cf059a2bcc` · 13 fuzzers

```bash
report_name=2022
fuzzers=(
    asn1 asn1parse bignum bndiv client cmp cms conf crl ct punycode server
    x509
)
```

### 2021

OpenSSL commit `805bdac5f37bb820658f70269941086bef6c085b` · 12 fuzzers

```bash
report_name=2021
fuzzers=(
    asn1 asn1parse bignum bndiv client cmp cms conf crl ct server x509
)
```

### baseline and 2026

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 31 fuzzers

```bash
report_name=baseline_2026
fuzzers=(
    acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct decoder
    dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12 provider punycode
    quic-client quic-lcidm quic-rcidm quic-server quic-srtm server slh-dsa
    smime v3name x509
)
```

### baseline+cms_verify

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 32 fuzzers

```bash
report_name=baseline+cms_verify
fuzzers=(
    cms_verify acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct
    decoder dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12 provider
    punycode quic-client quic-lcidm quic-rcidm quic-server quic-srtm server
    slh-dsa smime v3name x509
)
```

### baseline+cms_verify+pkcs7_verify

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 33 fuzzers

```bash
report_name=baseline+cms_verify+pkcs7_verify
fuzzers=(
    cms_verify pkcs7_verify acert asn1 asn1parse bignum bndiv client cmp cms
    conf crl ct decoder dtlsclient dtlsserver hashtable ml-dsa ml-kem pem
    pkcs12 provider punycode quic-client quic-lcidm quic-rcidm quic-server
    quic-srtm server slh-dsa smime v3name x509
)
```

### baseline+echconfiglist_parser

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 32 fuzzers

```bash
report_name=baseline+echconfiglist_parser
fuzzers=(
    echconfiglist_parser acert asn1 asn1parse bignum bndiv client cmp cms conf
    crl ct decoder dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12
    provider punycode quic-client quic-lcidm quic-rcidm quic-server quic-srtm
    server slh-dsa smime v3name x509
)
```

### baseline+pkcs7_verify

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 32 fuzzers

```bash
report_name=baseline+pkcs7_verify
fuzzers=(
    pkcs7_verify acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct
    decoder dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12 provider
    punycode quic-client quic-lcidm quic-rcidm quic-server quic-srtm server
    slh-dsa smime v3name x509
)
```

### baseline+store

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 32 fuzzers

```bash
report_name=baseline+store
fuzzers=(
    store acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct decoder
    dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12 provider punycode
    quic-client quic-lcidm quic-rcidm quic-server quic-srtm server slh-dsa
    smime v3name x509
)
```

### baseline+x509v3

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 32 fuzzers

```bash
report_name=baseline+x509v3
fuzzers=(
    x509v3 acert asn1 asn1parse bignum bndiv client cmp cms conf crl ct
    decoder dtlsclient dtlsserver hashtable ml-dsa ml-kem pem pkcs12 provider
    punycode quic-client quic-lcidm quic-rcidm quic-server quic-srtm server
    slh-dsa smime v3name x509
)
```

### baseline+all_new

OpenSSL commit `ecd8514e7ff9521bfe2bc6d19d59d192daff1833` · 36 fuzzers

```bash
report_name=baseline+all_new
fuzzers=(
    echconfiglist_parser pkcs7_verify cms_verify store x509v3 acert asn1
    asn1parse bignum bndiv client cmp cms conf crl ct decoder dtlsclient
    dtlsserver hashtable ml-dsa ml-kem pem pkcs12 provider punycode
    quic-client quic-lcidm quic-rcidm quic-server quic-srtm server slh-dsa
    smime v3name x509
)
```
