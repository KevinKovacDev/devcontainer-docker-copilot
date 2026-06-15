FROM node:22
RUN npm install -g @github/copilot typescript

# Copilot Provider-Aliase ins Image backen (fuer Agent unsichtbar)
COPY .devcontainer/aliases.sh    /etc/profile.d/copilot-aliases.sh
COPY .devcontainer/setup-dev.sh  /tmp/setup-dev.sh
RUN bash /tmp/setup-dev.sh