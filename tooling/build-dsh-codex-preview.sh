#!/usr/bin/env bash
# Build the independent Android edition with its existing upgrade identity.
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
version=$(sed -n 's/^version:[[:space:]]*\([^+[:space:]]*\).*/\1/p' "$root/app/pubspec.yaml")
name="${version}-codex-preview.1"
ORG_GRADLE_PROJECT_codexPreview=true DSH_BETA_TOKEN_FILE= \
  "$root/tooling/build-apk.sh" --release -f arm64 --build-name "$name" --no-companion --no-star --keep-daemon -- \
    --dart-define=DSH_UPDATE_REPO=Kylaan/dsh-go --dart-define=DSH_UPDATE_MIRRORS= "$@"
out="$root/dist/dsh-go-$name-arm64.apk"
mkdir -p "$root/dist"
cp "$root/app/build/app/outputs/flutter-apk/app-arm64-release.apk" "$out"
(cd "$root/dist" && sha256sum "${out##*/}" > "${out##*/}.sha256")
printf 'APK: %s\n' "$out"
