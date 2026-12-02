# ============================================================================ #
# Author: Tancredi-Paul Grozav <paul@grozav.info>
# ============================================================================ #
vault {
  # Use https or http
  address = "https://openbao.server.paul.grozav.info/"
}
auto_auth {
  method "approle" {
    config = {
      role_id_file_path = "/etc/openbao/agent/creds/role_id"
      secret_id_file_path = "/etc/openbao/agent/creds/secret_id"
      remove_secret_id_file_after_reading = false
    }
  }

  sink "file" {
    config = {
      path = "/run/openbao-secrets/token"
    }
  }
}

# One for every file to manage
template {
  source = "/etc/openbao/agent/templates/app1.cfg.tmpl"
  destination = "/home/user1/openbao-secrets--app1.cfg"
  # File readable by all, but ensure that no one else but user1 can enter
  # /home/user1 : chmod go-x /home/user1 
  perms = 0004
}
# ============================================================================ #
