#!/usr/bin/env bash
set -e

# Copilot-Aliase fuer jede Login-Shell laden
cat >> /home/node/.bashrc <<'EOF'

# --- Copilot Provider-Aliase (ins Image gebacken, fuer Agent unsichtbar) ---
[ -f /etc/profile.d/copilot-aliases.sh ] && source /etc/profile.d/copilot-aliases.sh
EOF