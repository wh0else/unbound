#!/usr/bin/env bash
set -euo pipefail

# --- Timezone --------------------------------------------------------------
if [ -n "${TZ:-}" ] && [ -f "/usr/share/zoneinfo/${TZ}" ]; then
    ln -snf "/usr/share/zoneinfo/${TZ}" /etc/localtime
    echo "$TZ" > /etc/timezone
fi

# unbound.conf is bind-mounted, so there's nothing to template here. Validate it
# first, so a typo gives a clear message in `docker logs`.
unbound-checkconf /etc/unbound/unbound.conf

exec unbound -d -c /etc/unbound/unbound.conf
