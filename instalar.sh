#!/bin/bash
# Instala o HERUPU DEPLOY no servidor. Uso:
#   curl -fsSL https://raw.githubusercontent.com/herupuassistencia/herupu-deploy/main/instalar.sh | bash -s -- central:sistema-central futebol:herupu-futebol
set -e
U=https://raw.githubusercontent.com/herupuassistencia/herupu-deploy/main
curl -fsSL $U/herupu-deploy -o /usr/local/bin/herupu-deploy && chmod +x /usr/local/bin/herupu-deploy
command -v rsync >/dev/null || apt-get install -y -qq rsync >/dev/null
cat > /etc/systemd/system/herupu-deploy.service <<'U'
[Unit]
Description=HERUPU DEPLOY - confere versoes novas no GitHub
[Service]
Type=oneshot
Environment=HOME=/root
Environment=PATH=__PATH__
ExecStart=/usr/local/bin/herupu-deploy verificar
U
cat > /etc/systemd/system/herupu-deploy.timer <<'U'
[Unit]
Description=HERUPU DEPLOY a cada minuto
[Timer]
OnBootSec=2min
OnUnitActiveSec=1min
[Install]
WantedBy=timers.target
U
sed -i "s#__PATH__#$(dirname "$(command -v node)"):/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin#" /etc/systemd/system/herupu-deploy.service
herupu-deploy preparar "$@"
systemctl daemon-reload && systemctl enable --now herupu-deploy.timer >/dev/null
echo; herupu-deploy chaves
