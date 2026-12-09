#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "$script_dir/.." && pwd)"
engine="${CONTAINER_ENGINE:-podman}"
base_image="${DEVCONTAINER_BASE_IMAGE:-solar-optimizer-devcontainer-base}"
linux_image="${LINUX_IMAGE:-solar-optimizer-linux}"

case "$engine" in
    podman|docker) ;;
    *)
        echo "CONTAINER_ENGINE must be either 'podman' or 'docker'." >&2
        exit 1
        ;;
esac

if ! command -v "$engine" >/dev/null 2>&1; then
    echo "Container engine '$engine' was not found. Install Podman or set CONTAINER_ENGINE=docker." >&2
    exit 1
fi

echo "Building the unmodified VS Code devcontainer base as $base_image..."
"$engine" build \
    --file "$repo_root/.devcontainer/Dockerfile" \
    --tag "$base_image" \
    "$repo_root/.devcontainer"

build_context="$(mktemp -d)"
trap 'rm -rf "$build_context"' EXIT
cp "$repo_root/requirements_dev.txt" "$repo_root/requirements_test.txt" "$build_context/"

echo "Building the shared Linux image as $linux_image..."
"$engine" build \
    --build-arg "DEVCONTAINER_BASE_IMAGE=$base_image" \
    --file "$script_dir/Dockerfile" \
    --tag "$linux_image" \
    "$build_context"
