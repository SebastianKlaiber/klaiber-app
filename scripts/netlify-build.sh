#!/usr/bin/env bash
set -euo pipefail

DART_VERSION="3.13.7"
JASPR_CLI_VERSION="0.23.5"

if [ -d "${HOME}/fvm/versions/3.47.9/bin/cache/dart-sdk/bin" ]; then
  export PATH="${HOME}/fvm/versions/3.47.9/bin/cache/dart-sdk/bin:${PATH}"
fi

current_dart_version=""
if command -v dart >/dev/null 2>&1; then
  current_dart_version="$(dart --version 2>&1 | sed -n 's/.*Dart SDK version: \([^ ]*\).*/\1/p' || true)"
fi

if [ "${current_dart_version}" != "${DART_VERSION}" ]; then
  os_name="$(uname -s)"
  arch_name="$(uname -m)"
  case "${os_name}:${arch_name}" in
    Linux:x86_64) dart_platform="linux-x64" ;;
    Linux:aarch64) dart_platform="linux-arm64" ;;
    Darwin:arm64) dart_platform="macos-arm64" ;;
    Darwin:x86_64) dart_platform="macos-x64" ;;
    *)
      echo "Unsupported OS/architecture for Dart SDK download: ${os_name}/${arch_name}" >&2
      exit 1
      ;;
  esac

  cache_root="${NETLIFY_BUILD_CACHE:-${HOME}/.cache}/dart-sdk-${DART_VERSION}"
  sdk_dir="${cache_root}/dart-sdk"
  if [ ! -x "${sdk_dir}/bin/dart" ] || [ ! -f "${sdk_dir}/version" ]; then
    rm -rf "${cache_root}"
    mkdir -p "${cache_root}"
    archive_path="${cache_root}/dartsdk.zip"
    sdk_url="https://storage.googleapis.com/dart-archive/channels/stable/release/${DART_VERSION}/sdk/dartsdk-${dart_platform}-release.zip"
    echo "Downloading Dart SDK ${DART_VERSION} (${dart_platform})..."
    curl -fsSL "${sdk_url}" -o "${archive_path}"
    if command -v unzip >/dev/null 2>&1; then
      unzip -q "${archive_path}" -d "${cache_root}"
    else
      python3 -m zipfile -e "${archive_path}" "${cache_root}"
    fi
    rm -f "${archive_path}"
  fi

  export PATH="${sdk_dir}/bin:${PATH}"
fi

export PATH="${HOME}/.pub-cache/bin:${PATH}"

dart --version
dart pub get
dart pub global activate jaspr_cli "${JASPR_CLI_VERSION}"
jaspr build --sitemap-domain=https://klaiber.app

test -f build/jaspr/index.html
test -f build/jaspr/privacy/index.html || test -f build/jaspr/privacy.html
test -f build/jaspr/sitemap.xml
test -f build/jaspr/robots.txt
test -f build/jaspr/llms.txt
test -f build/jaspr/site.webmanifest
test -f build/jaspr/images/tastebuddy_icon.png
test -f build/jaspr/images/tastebuddy_preview.webp
test -f build/jaspr/images/og-klaiber-tastebuddy.jpg
grep -q 'property="og:title"' build/jaspr/index.html
grep -q 'application/ld+json' build/jaspr/index.html
! grep -q 'main.client.dart.js' build/jaspr/index.html
echo "Jaspr build succeeded: build/jaspr ready."
