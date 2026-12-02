# ============================================================================ #
# Author: Tancredi-Paul Grozav <paul@grozav.info>
# ============================================================================ #
echo "Application started" &&
cat /openbao/secrets/config.xml &&
source /openbao/secrets/config.xml &&
echo curl -u ${sql_user} -p${sql_password} http://google.com &&
wget \
  -qO- \
  --header="X-Vault-Token: $(cat /openbao/secre)" \
  http://127.0.0.1:8100/v1/database/creds/my-role \
  &&
echo "Application ended" &&
true
# ============================================================================ #
