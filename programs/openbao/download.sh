# ============================================================================ #
# Author: Tancredi-Paul Grozav <paul@grozav.info>
# ============================================================================ #
script_dir="$( cd $( dirname ${0} ) && pwd -P )" &&
set -x &&
OS="linux" &&
ARCH="amd64" &&
VERSION=$(curl -s https://api.github.com/repos/openbao/openbao/releases/latest |
  jq -r '.tag_name' | cut -d'v' -f2-) &&
url="https://github.com/openbao/openbao/releases/download/v${VERSION}" &&
url="${url}/openbao_${VERSION}_${OS}_${ARCH}.tar.gz" &&
curl -LO ${url} &&
tar -xzf "openbao_${VERSION}_${OS}_${ARCH}.tar.gz" bao &&
true
# ============================================================================ #
