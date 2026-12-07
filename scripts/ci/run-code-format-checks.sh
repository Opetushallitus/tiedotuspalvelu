#!/usr/bin/env bash
set -o errexit -o nounset -o pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && cd ../.. && pwd)"
source "${repo}/scripts/lib/common-functions.sh"

function main {
  run_prettier_check
  run_java_check
}

function run_prettier_check {
  cd "$repo/infra"
  init_nodejs
  pnpm_ci_if_needed
  pnpm exec prettier . --check

  cd "$repo/web"
  init_nodejs
  pnpm_ci_if_needed
  pnpm exec prettier . --check
}

function run_java_check {
  cd "$repo"
  select_java_version 21
  ./mvnw fmt:check
}

main "$@"
