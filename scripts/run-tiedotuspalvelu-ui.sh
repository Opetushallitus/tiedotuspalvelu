#!/usr/bin/env bash
set -o errexit -o nounset -o pipefail
source "$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )/lib/common-functions.sh"

function main {
  cd "${repo}/web"
  init_nodejs
  pnpm_ci_if_needed
  pnpm exec webpack serve --config-name tiedotuspalvelu
}

main "$@"
