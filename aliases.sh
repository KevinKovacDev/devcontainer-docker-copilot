# === Copilot CLI: Modell-/Provider-Aliase ===
# Jeder Alias traegt seine KOMPLETTE Provider-Config selbst.
# Nicht global exporten und mischen: Ollama (WIRE_API=responses, /v1) und
# Anthropic (TYPE=anthropic, kein WIRE_API) beissen sich, weil Reste vom
# einen in den anderen Lauf lecken.

# --- lokal (Ollama ueber den Host) ---
alias cop-qwen='COPILOT_PROVIDER_BASE_URL=http://host.docker.internal:11434/v1 COPILOT_PROVIDER_API_KEY= COPILOT_PROVIDER_WIRE_API=responses COPILOT_MODEL=qwen3:8b copilot'
alias cop-qwen-big='COPILOT_PROVIDER_BASE_URL=http://host.docker.internal:11434/v1 COPILOT_PROVIDER_API_KEY= COPILOT_PROVIDER_WIRE_API=responses COPILOT_MODEL=qwen3:30b copilot'

# --- Cloud (Anthropic, Key kommt aus der Env) ---
alias cop-claude='COPILOT_PROVIDER_TYPE=anthropic COPILOT_PROVIDER_BASE_URL=https://api.anthropic.com COPILOT_PROVIDER_API_KEY=$ANTHROPIC_API_KEY COPILOT_MODEL=claude-sonnet-4-6 copilot'